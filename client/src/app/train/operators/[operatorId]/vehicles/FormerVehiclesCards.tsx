import { TrainOperatorVehicleSummary } from "@/app/api/types/train"
import { VehicleCard } from "./VehicleCard"

interface FormerVehiclesCardsProps {
    formerVehicles: TrainOperatorVehicleSummary[]
}

const FormerVehiclesCards = ({ formerVehicles }: FormerVehiclesCardsProps) => (
    <section className="space-y-4">
        <h2 className="text-lg font-semibold text-gray-800">
            Former vehicles ({formerVehicles.length})
        </h2>
        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
            {formerVehicles.map((vehicle) => (
                <VehicleCard key={vehicle.train_vehicle_id} vehicle={vehicle} />
            ))}
        </div>
    </section>)

export default FormerVehiclesCards