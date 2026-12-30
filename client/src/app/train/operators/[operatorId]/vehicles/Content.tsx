"use client"

import { ClientContext } from "@/app/contexts/client"
import { useContext, useMemo, useState } from "react"
import { TrainOperatorVehicleSummary } from "@/app/api/types/train"
import { ClassGroupOption, getClassGroups } from "@/app/utils/train/vehicles"
import ErrorCard from "./ErrorCard"
import LoadingCards from "@/app/components/LoadingCards"
import Header from "./Header"
import NoVehiclesCard from "./NoVehiclesCard"
import CurrentVehiclesCards from "./CurrentVehiclesCards"
import FormerVehiclesCards from "./FormerVehiclesCards"
import { filterByText } from "@/app/utils/filter"

const filterVehicleByClass = (vehicle: TrainOperatorVehicleSummary, selectedClassFilter: string) => {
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
}


const filterVehicleByText = (
    vehicle: TrainOperatorVehicleSummary,
    searchQuery: string
) => {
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

const classifyVehicles = (filteredVehicles: TrainOperatorVehicleSummary[]) => {
    const current = []
    const former = []

    for (const v of filteredVehicles) {
        if (v.end_date) {
            former.push(v)
        } else {
            current.push(v)
        }
    }

    return { currentVehicles: current, formerVehicles: former }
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

    const classGroups = useMemo<ClassGroupOption[]>(() =>
        operatorVehiclesResponse
            ? getClassGroups(operatorVehiclesResponse.vehicles)
            : []
        , [operatorVehiclesResponse])

    const filteredVehicles = useMemo(() => {
        if (!operatorVehiclesResponse) {
            return []
        }
        return operatorVehiclesResponse.vehicles.filter(
            vehicle =>
                filterVehicleByClass(vehicle, searchQuery)
                && filterVehicleByText(vehicle, selectedClassFilter))
    }, [operatorVehiclesResponse, searchQuery, selectedClassFilter])

    const { currentVehicles, formerVehicles } = useMemo(
        () => classifyVehicles(filteredVehicles),
        [filteredVehicles]
    )

    return (
        isLoading
            ? <LoadingCards />
            : error
                ? <ErrorCard operatorId={operatorId} error={error} />
                :
                <div className="max-w-7xl mx-auto p-6 space-y-8">
                    <Header
                        operatorVehiclesResponse={operatorVehiclesResponse}
                        searchQuery={searchQuery}
                        setSearchQuery={setSearchQuery}
                        classGroups={classGroups}
                        selectedClassFilter={selectedClassFilter}
                        setSelectedClassFilter={setSelectedClassFilter}
                        filteredVehicles={filteredVehicles}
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
                                />
                            )}
                            {formerVehicles.length > 0 && (
                                <FormerVehiclesCards
                                    formerVehicles={formerVehicles}
                                />
                            )}
                        </div>
                    )}
                </div>
    )
}

export default Content
