import { TrainOperatorVehicleSummary } from "@/app/api/types/train"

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
    let classText = `Class ${vehicle.class_no}`
    if (vehicle.subclass_no !== null) {
        classText = `${classText}/${vehicle.subclass_no}`
    }
    const nameText =
        vehicle.subclass_name != null
            ? ` '${vehicle.subclass_name}'`
            : vehicle.class_name
                ? ` '${vehicle.class_name}'`
                : ""
    return `${classText}${nameText}`
}

interface VehicleCardProps {
    vehicle: TrainOperatorVehicleSummary
    isSeen?: boolean
}

export const VehicleCard = ({ vehicle, isSeen = false }: VehicleCardProps) => {
    return (
        <div
            className={`p-5 rounded-lg border shadow-sm transition-all flex flex-col justify-between space-y-4 hover:shadow-md ${isSeen
                    ? "bg-emerald-50/40 border-emerald-300"
                    : "bg-white border-gray-200"
                }`}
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

                    <div className="flex flex-col items-end gap-1.5">
                        {isSeen && (
                            <span className="inline-flex items-center gap-1 px-2.5 py-0.5 text-xs font-semibold rounded-full bg-emerald-100 text-emerald-800 border border-emerald-200">
                                <svg
                                    aria-hidden="true"
                                    className="w-3 h-3"
                                    viewBox="0 0 20 20"
                                    fill="currentColor"
                                >
                                    <path
                                        fillRule="evenodd"
                                        d="M16.704 4.153a.75.75 0 01.143 1.052l-8 10.5a.75.75 0 01-1.127.075l-4.5-4.5a.75.75 0 011.06-1.06l3.894 3.893 7.48-9.817a.75.75 0 011.05-.143z"
                                        clipRule="evenodd"
                                    />
                                </svg>
                                Seen
                            </span>
                        )}
                        {vehicle.brand?.name && (
                            <span className="px-2.5 py-0.5 text-xs font-medium rounded-full bg-slate-100 text-slate-800 border border-slate-200">
                                {vehicle.brand.name}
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
