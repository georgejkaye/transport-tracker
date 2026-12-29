"use client"

import { ClientContext } from "@/app/contexts/client"
import { useContext, useMemo, useState } from "react"
import { VehicleCard } from "./VehicleCard"
import { TrainOperatorVehiclesResponse, TrainOperatorVehicleSummary } from "@/app/utils/train"

interface SubclassOption {
    value: string
    label: string
    subclassNo: number
}

interface ClassGroupOption {
    classNo: number
    value: string
    label: string
    subclasses: SubclassOption[]
}

interface HeaderProps {
    operatorVehiclesResponse: TrainOperatorVehiclesResponse | undefined
    searchQuery: string
    setSearchQuery: (searchQuery: string) => void
    selectedClassFilter: string
    setSelectedClassFilter: (selectedClassFilter: string) => void
    currentVehicles: TrainOperatorVehicleSummary[]
    formerVehicles: TrainOperatorVehicleSummary[],
    filteredVehicles: TrainOperatorVehicleSummary[],
    classGroups: ClassGroupOption[]
}

const Header = ({ operatorVehiclesResponse, searchQuery, setSearchQuery, selectedClassFilter, setSelectedClassFilter, currentVehicles, formerVehicles, filteredVehicles, classGroups }: HeaderProps) => {
    const startYear = operatorVehiclesResponse?.start_date?.substring(0, 4) ?? ""
    const endYear = operatorVehiclesResponse?.end_date?.substring(0, 4) ?? ""
    const yearString = startYear || endYear ? ` (${startYear}-${endYear})` : ""

    const showClassDropdown =
        classGroups.length > 1 || (classGroups.length === 1 && classGroups[0] && classGroups[0].subclasses.length > 1)

    return (
        <div className="flex flex-col md:flex-row md:items-center justify-between gap-4 border-b pb-4">
            <div>
                <h1 className="text-2xl font-bold text-gray-900">
                    {operatorVehiclesResponse?.name}
                    {yearString} vehicles
                </h1>
                <p className="text-sm text-gray-500">
                    Showing {filteredVehicles.length} of {operatorVehiclesResponse?.vehicles.length ?? 0} vehicles
                </p>
            </div>

            <div className="flex flex-col sm:flex-row gap-3">
                {showClassDropdown && (
                    <select
                        value={selectedClassFilter}
                        onChange={(e) => setSelectedClassFilter(e.target.value)}
                        className="px-3 py-2 border border-gray-300 rounded-md text-sm bg-white focus:outline-none focus:ring-2 focus:ring-blue-500"
                    >
                        <option value="all">All classes</option>
                        {classGroups.map((group) =>
                        (
                            <optgroup key={group.classNo} label={group.label}>
                                <option value={group.value}>{group.label}</option>
                                {group.subclasses.map((sub) => (
                                    <option key={sub.value} value={sub.value}>
                                        {sub.label}
                                    </option>
                                ))}
                            </optgroup>
                        ),
                        )}
                    </select>
                )}

                <input
                    type="text"
                    placeholder="Search"
                    value={searchQuery}
                    onChange={(e) => setSearchQuery(e.target.value)}
                    className="px-3 py-2 border border-gray-300 rounded-md text-sm w-full sm:w-64 focus:outline-none focus:ring-2 focus:ring-blue-500"
                />
            </div>
        </div>
    )
}

interface ContentProps {
    operatorId: number
}

const Content = ({ operatorId }: ContentProps) => {
    const { client } = useContext(ClientContext)
    const [searchQuery, setSearchQuery] = useState("")
    const [selectedClassFilter, setSelectedClassFilter] = useState<string>("all")

    const {
        data: operatorVehiclesResponse,
        isLoading,
        error,
    } = client.useQuery("get", "/train/operators/{operator_id}/vehicles", {
        params: { path: { operator_id: operatorId } },
    })

    const classGroups = useMemo<ClassGroupOption[]>(() => {
        if (!operatorVehiclesResponse) {
            return []
        }

        const groups = new Map<
            number,
            {
                classNo: number
                className: string | null
                subclasses: Map<number, string | null>
            }
        >()

        for (const v of operatorVehiclesResponse.vehicles) {
            let group = groups.get(v.class_no)
            if (!group) {
                group = {
                    classNo: v.class_no,
                    className: v.class_name ?? null,
                    subclasses: new Map(),
                }
                groups.set(v.class_no, group)
            } else if (!group.className && v.class_name) {
                group.className = v.class_name
            }

            if (v.subclass_no != null) {
                const existingName = group.subclasses.get(v.subclass_no)
                if (!existingName) {
                    group.subclasses.set(v.subclass_no, v.subclass_name ?? null)
                }
            }
        }

        return Array.from(groups.values())
            .sort((a, b) => a.classNo - b.classNo)
            .map((g) => {
                const baseLabel = g.className ? `Class ${g.classNo} (${g.className})` : `Class ${g.classNo}`
                const subclasses = Array.from(g.subclasses.entries())
                    .sort((a, b) => a[0] - b[0])
                    .map(([subclassNo, subclassName]) => ({
                        subclassNo,
                        value: `subclass:${g.classNo}-${subclassNo}`,
                        label: subclassName
                            ? `Class ${g.classNo}/${subclassNo} (${subclassName})`
                            : `Class ${g.classNo}/${subclassNo}`,
                    }))

                return {
                    classNo: g.classNo,
                    value: `class:${g.classNo}`,
                    label: baseLabel,
                    subclasses,
                }
            })
    }, [operatorVehiclesResponse])

    const filteredVehicles = useMemo(() => {
        return (operatorVehiclesResponse?.vehicles ?? []).filter((v) => {
            if (selectedClassFilter !== "all") {
                if (selectedClassFilter.startsWith("class:")) {
                    const targetClass = Number(selectedClassFilter.slice("class:".length))
                    if (v.class_no !== targetClass) return false
                } else if (selectedClassFilter.startsWith("subclass:")) {
                    const [targetClass, targetSubclass] = selectedClassFilter
                        .slice("subclass:".length)
                        .split("-")
                        .map(Number)
                    if (v.class_no !== targetClass || v.subclass_no !== targetSubclass) return false
                }
            }

            if (!searchQuery.trim()) return true

            const q = searchQuery.toLowerCase()
            const fullClassSlash = v.subclass_no != null ? `${v.class_no}/${v.subclass_no}` : ""
            return (
                String(v.vehicle_no).includes(q) ||
                (v.vehicle_name?.toLowerCase().includes(q) ?? false) ||
                String(v.class_no).includes(q) ||
                (v.class_name?.toLowerCase().includes(q) ?? false) ||
                (v.subclass_no != null && String(v.subclass_no).includes(q)) ||
                (v.subclass_name?.toLowerCase().includes(q) ?? false) ||
                fullClassSlash.includes(q) ||
                (v.brand?.name?.toLowerCase().includes(q) ?? false)
            )
        })
    }, [operatorVehiclesResponse, searchQuery, selectedClassFilter])

    const { currentVehicles, formerVehicles } = useMemo(() => {
        const current: typeof filteredVehicles = []
        const former: typeof filteredVehicles = []

        for (const v of filteredVehicles) {
            if (v.end_date) {
                former.push(v)
            } else {
                current.push(v)
            }
        }

        return { currentVehicles: current, formerVehicles: former }
    }, [filteredVehicles])

    if (isLoading) {
        return (
            <div className="max-w-7xl mx-auto p-6">
                <div className="h-8 w-48 bg-gray-200 rounded animate-pulse mb-6" />
                <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
                    {[...Array(6)].map((_, i) => (
                        <div key={i} className="h-44 bg-gray-100 rounded-lg border border-gray-200 animate-pulse" />
                    ))}
                </div>
            </div>
        )
    }

    if (error) {
        const [title, message] =
            error.detail === "Not Found"
                ? ["Operator not found", `Operator ${operatorId} does not exist`]
                : ["Failed to load operator vehicles", `Could not retrieve vehicles for operator ${operatorId}`]

        return (
            <div className="max-w-7xl mx-auto p-6">
                <div className="p-4 rounded-lg bg-red-50 border border-red-200 text-red-700">
                    <h2 className="font-semibold">{title}</h2>
                    <p className="text-sm mt-1">{message}</p>
                </div>
            </div>
        )
    }

    const hasBothCurrentAndFormer = currentVehicles.length > 0 && formerVehicles.length > 0

    return (
        <div className="max-w-7xl mx-auto p-6 space-y-8">
            <Header
                operatorVehiclesResponse={operatorVehiclesResponse}
                searchQuery={searchQuery}
                setSearchQuery={setSearchQuery}
                currentVehicles={currentVehicles}
                formerVehicles={formerVehicles}
                classGroups={classGroups}
                selectedClassFilter={selectedClassFilter}
                setSelectedClassFilter={setSelectedClassFilter}
                filteredVehicles={filteredVehicles}
            />

            {filteredVehicles.length === 0 ? (
                <div className="text-center py-12 bg-gray-50 rounded-lg border border-dashed border-gray-300">
                    <p className="text-gray-500">
                        {searchQuery || selectedClassFilter !== "all"
                            ? "No vehicles match your current filters."
                            : "No vehicles found for this operator."}
                    </p>
                </div>
            ) : (
                <div className="space-y-8">
                    {currentVehicles.length > 0 && (
                        <section className="space-y-4">
                            {hasBothCurrentAndFormer && (
                                <h2 className="text-lg font-semibold text-gray-800">
                                    Current vehicles ({currentVehicles.length})
                                </h2>
                            )}
                            <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
                                {currentVehicles.map((vehicle) => (
                                    <VehicleCard key={vehicle.train_vehicle_id} vehicle={vehicle} />
                                ))}
                            </div>
                        </section>
                    )}

                    {formerVehicles.length > 0 && (
                        <section className="space-y-4">
                            <h2 className="text-lg font-semibold text-gray-800">
                                Former vehicles ({formerVehicles.length})
                            </h2>
                            <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
                                {formerVehicles.map((vehicle) => (
                                    <VehicleCard key={vehicle.train_vehicle_id} vehicle={vehicle} />
                                ))}
                            </div>
                        </section>
                    )}
                </div>
            )}
        </div>
    )
}

export default Content
