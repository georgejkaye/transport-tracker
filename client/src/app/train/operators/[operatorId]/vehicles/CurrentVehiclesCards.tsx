import { TrainOperatorVehicleSummary } from "@/app/api/types/train"
import { VehicleCard } from "./VehicleCard"

interface CurrentVehiclesCardProps {
    currentVehicles: TrainOperatorVehicleSummary[]
    formerVehicles: TrainOperatorVehicleSummary[]
    userVehicleIds?: Set<number>
}

const CurrentVehiclesCards = ({
    currentVehicles,
    formerVehicles,
    userVehicleIds,
}: CurrentVehiclesCardProps) => (
    <section className="space-y-4">
        {formerVehicles.length > 0 && (
            <h2 className="text-lg font-semibmld text-gray-800">
                Current vehicles ({currentVehicles.length})
            </h2>
        )}
        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
            {currentVehicles.map((vehicle) => (
                <VehicleCard
                    key={vehicle.train_vehicle_id}
                    vehicle={vehicle}
                    isSeen={userVehicleIds?.has(vehicle.train_vehicle_id) ?? false}
                />
            ))}
        </div>
    </section>
)

export default CurrentVehiclesCards
