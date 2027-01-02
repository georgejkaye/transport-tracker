import { TrainOperatorVehicleSummary } from "@/app/api/types/train"
import { VehicleCard } from "./VehicleCard"

interface NonCurrentVehiclesCardsProps {
    vehicleType: "Former" | "Future"
    vehicles: TrainOperatorVehicleSummary[]
    userVehicleIds?: Set<number>
}

const NonCurrentVehiclesCards = ({
    vehicleType,
    vehicles,
    userVehicleIds,
}: NonCurrentVehiclesCardsProps) => (
    <section className="space-y-4">
        <h2 className="text-lg font-semibold text-gray-800">
            {vehicleType} vehicles ({vehicles.length})
        </h2>
        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
            {vehicles.map((vehicle) => (
                <VehicleCard
                    key={vehicle.train_vehicle_id}
                    vehicle={vehicle}
                    isSeen={userVehicleIds?.has(vehicle.train_vehicle_id) ?? false}
                />
            ))}
        </div>
    </section>
)

export default NonCurrentVehiclesCards
