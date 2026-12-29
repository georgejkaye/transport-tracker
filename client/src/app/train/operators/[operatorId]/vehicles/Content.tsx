"use client"

import { ClientContext } from "@/app/contexts/client"
import { useContext, useMemo, useState } from "react"
import { VehicleCard } from "./VehicleCard"


interface ContentProps {
    operatorId: number
}

const Content = ({ operatorId }: ContentProps) => {
    const { client } = useContext(ClientContext)
    const [searchQuery, setSearchQuery] = useState("")
    const [selectedClass, setSelectedClass] = useState<string>("all")

    const {
        data: operatorVehiclesResponse,
        isLoading,
        error,
    } = client.useQuery("get", "/train/operators/{operator_id}/vehicles", {
        params: { path: { operator_id: operatorId } },
    })

    const availableClasses = useMemo(() => {
        if (!operatorVehiclesResponse) {
            return []
        }
        const classMap = new Map<number, string>()
        operatorVehiclesResponse.vehicles.forEach((v) => {
            const label = v.class_name ? `Class ${v.class_no} (${v.class_name})` : `Class ${v.class_no}`
            classMap.set(v.class_no, label)
        })
        return Array.from(classMap.entries()).sort((a, b) => a[0] - b[0])
    }, [operatorVehiclesResponse])

    const filteredVehicles = useMemo(() => {
        return (operatorVehiclesResponse?.vehicles ?? []).filter((v) => {
            if (selectedClass !== "all" && String(v.class_no) !== selectedClass) {
                return false
            }
            if (!searchQuery.trim()) return true

            const q = searchQuery.toLowerCase()
            return (
                String(v.vehicle_no).includes(q) ||
                (v.vehicle_name?.toLowerCase().includes(q) ?? false) ||
                String(v.class_no).includes(q) ||
                (v.class_name?.toLowerCase().includes(q) ?? false) ||
                (v.subclass_no && String(v.subclass_no).includes(q)) ||
                (v.brand?.name?.toLowerCase().includes(q) ?? false)
            )
        })
    }, [operatorVehiclesResponse, searchQuery, selectedClass])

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
            (error.detail === "Not Found")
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

    const startYear = operatorVehiclesResponse?.start_date?.substring(0, 4) ?? ""
    const endYear = operatorVehiclesResponse?.end_date?.substring(0, 4) ?? ""
    const yearString = startYear || endYear ? ` (${startYear}-${endYear})` : ""

    return (
        <main className="max-w-7xl mx-auto p-6 space-y-6">
            <div className="flex flex-col md:flex-row md:items-center justify-between gap-4 border-b pb-4">
                <div>
                    <h1 className="text-2xl font-bold text-gray-900">{operatorVehiclesResponse?.name}{yearString} vehicles</h1>
                    <p className="text-sm text-gray-500">
                        Showing {filteredVehicles.length} of {operatorVehiclesResponse?.vehicles.length ?? 0} vehicles
                    </p>
                </div>

                <div className="flex flex-col sm:flex-row gap-3">
                    {availableClasses.length > 1 && (
                        <select
                            value={selectedClass}
                            onChange={(e) => setSelectedClass(e.target.value)}
                            className="px-3 py-2 border border-gray-300 rounded-md text-sm bg-white focus:outline-none focus:ring-2 focus:ring-blue-500"
                        >
                            <option value="all">All classes</option>
                            {availableClasses.map(([classNo, label]) => (
                                <option key={classNo} value={String(classNo)}>
                                    {label}
                                </option>
                            ))}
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

            {filteredVehicles.length === 0 ? (
                <div className="text-center py-12 bg-gray-50 rounded-lg border border-dashed border-gray-300">
                    <p className="text-gray-500">
                        {searchQuery || selectedClass !== "all"
                            ? "No vehicles match your current filters."
                            : "No vehicles found for this operator."}
                    </p>
                </div>
            ) : (
                <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
                    {filteredVehicles.map((vehicle) => (
                        <VehicleCard key={vehicle.train_vehicle_id} vehicle={vehicle} />
                    ))}
                </div>
            )}
        </main>
    )
}

export default Content