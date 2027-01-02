"use client"

import { ClientContext } from "@/app/contexts/client"
import { useContext, useMemo, useState } from "react"
import { TrainOperatorVehicleSummary } from "@/app/api/types/train"
import { ClassGroupOption, getClassGroups } from "@/app/utils/train/vehicles"
import LoadingCards from "@/app/components/LoadingCards"
import Header, { SeenStatusFilter } from "./Header"
import NoVehiclesCard from "./NoVehiclesCard"
import CurrentVehiclesCards from "./CurrentVehiclesCards"
import NonCurrentVehiclesCards from "./NonCurrentVehiclesCards"
import { filterByText } from "@/app/utils/filter"
import { getIsoDateString } from "@/app/utils/datetime"
import ErrorCard from "@/app/components/ErrorCard"
import { UserContext } from "@/app/contexts/user"

const filterVehicleByClass = (vehicle: TrainOperatorVehicleSummary, selectedClassFilter: string): boolean => {
    if (selectedClassFilter !== "all") {
        if (selectedClassFilter.startsWith("class:")) {
            const targetClass = Number(selectedClassFilter.slice("class:".length))
            if (vehicle.class_no !== targetClass) {
                return false
            }
        } else if (selectedClassFilter.startsWith("subclass:")) {
            const [targetClass, targetSubclass] = selectedClassFilter
                .slice("subclass:".length)
                .split("-")
                .map(Number)
            if (vehicle.class_no !== targetClass || vehicle.subclass_no !== targetSubclass) {
                return false
            }
        }
    }

    return true
}


const filterVehicleByText = (
    vehicle: TrainOperatorVehicleSummary,
    searchQuery: string
): boolean => {
    const fullClassSlash = vehicle.subclass_no != null ? `${vehicle.class_no}/${vehicle.subclass_no}` : ""
    const stringsToCheck = [
        vehicle.vehicle_no,
        vehicle.vehicle_name,
        vehicle.class_no,
        vehicle.class_name,
        vehicle.subclass_no,
        vehicle.subclass_name,
        fullClassSlash,
        vehicle.brand?.name
    ]
    return filterByText(stringsToCheck, searchQuery)
}

const classifyVehicles = (filteredVehicles: TrainOperatorVehicleSummary[], startDate: string, endDate: string) => {
    const current = []
    const former = []
    const future = []

    for (const v of filteredVehicles) {
        if (v.end_date && v.end_date < startDate) {
            former.push(v)
        } else if (v.start_date && v.start_date > endDate) {
            future.push(v)
        } else {
            current.push(v)
        }
    }

    return { currentVehicles: current, formerVehicles: former, futureVehicles: future }
}

interface ContentProps {
    operatorId: number
}

const Content = ({ operatorId }: ContentProps) => {
    const today = getIsoDateString(new Date())
    const { client } = useContext(ClientContext)
    const { user } = useContext(UserContext)
    const [searchQuery, setSearchQuery] = useState("")
    const [selectedClassFilter, setSelectedClassFilter] = useState<string>("all")
    const [seenFilter, setSeenFilter] = useState<SeenStatusFilter>("all")
    const [startDate, setStartDate] = useState<string>(today)
    const [endDate, setEndDate] = useState<string>(today)

    const {
        data: operatorVehiclesResponse,
        isLoading,
        error,
    } = client.useQuery("get", "/train/operators/{operator_id}/vehicles", {
        params: { path: { operator_id: operatorId } },
    })

    const { data: userOperatorVehiclesResponse } = client.useQuery(
        "get",
        "/users/{user_id}/train/operators/{operator_id}/vehicles",
        {
            params: {
                path: {
                    user_id: 1,
                    operator_id: operatorId,
                },
            },
        }, { enabled: !!user }
    )

    const userVehicleIds = useMemo<Set<number>>(() => {
        if (!userOperatorVehiclesResponse) {
            return new Set()
        }
        return new Set(userOperatorVehiclesResponse.map(vehicle => vehicle.train_vehicle_id))
    }, [userOperatorVehiclesResponse])

    const classGroups = useMemo<ClassGroupOption[]>(() =>
        operatorVehiclesResponse
            ? getClassGroups(operatorVehiclesResponse.vehicles)
            : []
        , [operatorVehiclesResponse])

    const filteredVehicles = useMemo(() => {
        if (!operatorVehiclesResponse) {
            return []
        }
        return operatorVehiclesResponse.vehicles.filter((vehicle) => {
            if (!filterVehicleByClass(vehicle, selectedClassFilter)) {
                return false
            }
            if (!filterVehicleByText(vehicle, searchQuery)) {
                return false
            }
            const isSeen = userVehicleIds.has(vehicle.train_vehicle_id)
            if (seenFilter === "seen" && !isSeen) {
                return false
            }
            if (seenFilter === "unseen" && isSeen) {
                return false
            }
            return true
        })
    }, [operatorVehiclesResponse, searchQuery, selectedClassFilter, seenFilter, userVehicleIds])

    const { currentVehicles, formerVehicles, futureVehicles } = useMemo(
        () => classifyVehicles(filteredVehicles, startDate, endDate),
        [filteredVehicles, startDate, endDate]
    )

    if (error) {
        const [title, message] =
            error.detail === "Not Found"
                ? ["Operator not found", `Operator ${operatorId} does not exist`]
                : ["Failed to load operator vehicles", `Could not retrieve vehicles for operator ${operatorId}`]
        return <ErrorCard title={title} message={message} />
    }

    return (
        isLoading
            ? <LoadingCards />
            : <div className="max-w-7xl mx-auto p-6 space-y-8">
                <Header
                    operatorVehiclesResponse={operatorVehiclesResponse}
                    searchQuery={searchQuery}
                    setSearchQuery={setSearchQuery}
                    classGroups={classGroups}
                    startDate={startDate}
                    setStartDate={setStartDate}
                    endDate={endDate}
                    setEndDate={setEndDate}
                    selectedClassFilter={selectedClassFilter}
                    setSelectedClassFilter={setSelectedClassFilter}
                    seenFilter={seenFilter}
                    setSeenFilter={setSeenFilter}
                    filteredVehicles={filteredVehicles}
                    userCount={userOperatorVehiclesResponse ? userVehicleIds.size : undefined}
                />

                {filteredVehicles.length === 0 ? (
                    <NoVehiclesCard
                        searchQuery={searchQuery}
                        selectedClassFilter={selectedClassFilter}
                    />
                ) : (
                    <div className="space-y-8">
                        {currentVehicles.length > 0 && (
                            <CurrentVehiclesCards
                                currentVehicles={currentVehicles}
                                formerVehicles={formerVehicles}
                                userVehicleIds={userVehicleIds}
                            />
                        )}
                        {formerVehicles.length > 0 && (
                            <NonCurrentVehiclesCards
                                vehicleType={"Former"}
                                vehicles={formerVehicles}
                                userVehicleIds={userVehicleIds}
                            />
                        )}
                        {futureVehicles.length > 0 && (
                            <NonCurrentVehiclesCards
                                vehicleType={"Future"}
                                vehicles={futureVehicles}
                                userVehicleIds={userVehicleIds}
                            />
                        )}
                    </div>
                )}
            </div>
    )
}

export default Content
