import { TrainOperatorVehicleSummary } from "@/app/utils/train"

const formatDate = (dateStr: string | null) => {
    if (!dateStr) {
        return null
    }
    return new Date(dateStr).toLocaleDateString("en-GB", {
        day: "numeric",
        month: "short",
        year: "numeric",
    })
}

const getUnitClassDescriptor = (vehicle: TrainOperatorVehicleSummary) => {
    var classText = `Class ${vehicle.class_no}`
    if (vehicle.subclass_no !== null) {
        classText = `${classText}/${vehicle.subclass_no}`
    }
    const nameText = vehicle.subclass_name != null ? ` '${vehicle.subclass_name}'` : vehicle.class_name ? ` '${vehicle.class_name}'` : ""
    return `${classText}${nameText}`
}

export const VehicleCard = ({ vehicle }: { vehicle: TrainOperatorVehicleSummary }) => {
    const isHistoric = Boolean(vehicle.end_date)

    const cardColours = isHistoric
        ? "bg-gray-50 border-gray-200 opacity-85"
        : "bg-white border-gray-200 hover:shadow-md"

    return (
        <div
            className={`p-5 rounded-lg border shadow-sm transition-shadow flex flex-col justify-between space-y-4 ${cardColours}`}
        >
            <div>
                <div className="flex items-start justify-between gap-2">
                    <div>
                        <h2 className="text-lg font-bold text-gray-900 font-mono">
                            {vehicle.vehicle_no}
                        </h2>
                        {vehicle.vehicle_name && (
                            <p className="text-sm font-medium text-blue-700">
                                &ldquo;{vehicle.vehicle_name}&rdquo;
                            </p>
                        )}
                    </div>

                    <div className="flex flex-col items-end gap-1">
                        {vehicle.brand?.name && (
                            <span className="px-2.5 py-0.5 text-xs font-medium rounded-full bg-slate-100 text-slate-800 border border-slate-200">
                                {vehicle.brand.name}
                            </span>
                        )}
                        {isHistoric && (
                            <span className="px-2 py-0.5 text-xs font-medium rounded bg-amber-100 text-amber-800">
                                Former
                            </span>
                        )}
                    </div>
                </div>

                <div className="mt-3 text-sm text-gray-600 space-y-0.5">
                    <p className="font-medium text-gray-800">
                        {getUnitClassDescriptor(vehicle)}
                    </p>
                </div>
            </div>

            <div className="pt-3 border-t border-gray-100 flex items-center justify-between text-xs text-gray-500">
                <span>
                    {vehicle.cars} {vehicle.cars === 1 ? "car" : "cars"}
                </span>
                <span>
                    {vehicle.start_date && vehicle.end_date
                        ? `${formatDate(vehicle.start_date)} – ${formatDate(vehicle.end_date)}`
                        : vehicle.start_date
                            ? `In service since ${formatDate(vehicle.start_date)}`
                            : vehicle.end_date
                                ? `Withdrawn ${formatDate(vehicle.end_date)}`
                                : ""}
                </span>
            </div>
        </div>
    )
}
