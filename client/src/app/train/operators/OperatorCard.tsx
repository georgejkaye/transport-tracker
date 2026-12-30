import { TrainOperatorSummary } from "@/app/api/types/train"
import Link from "next/link"

interface OperatorCardProps {
    operator: TrainOperatorSummary
}

const OperatorCard = ({ operator }: OperatorCardProps) => {
    const startYear = operator.start_date?.substring(0, 4) ?? ""
    const endYear = operator.end_date?.substring(0, 4) ?? ""
    const yearString = startYear || endYear ? `${startYear}-${endYear}` : null

    const badgeBg = operator.bg_colour ?? "#1f2937"
    const badgeFg = operator.fg_colour ?? "#ffffff"

    return (
        <Link
            key={operator.id}
            href={`/train/operators/${operator.id}/vehicles`}
            className="group flex flex-col justify-between p-4 bg-white border border-gray-200 rounded-lg shadow-sm hover:border-blue-500 hover:shadow-md focus:outline-none focus:ring-2 focus:ring-blue-500 transition-all"
        >
            <div className="flex items-start justify-between gap-3">
                <div className="min-w-0">
                    <h2 className="text-base font-semibold text-gray-900 group-hover:text-blue-600 transition-colors truncate">
                        {operator.name}
                    </h2>
                    {yearString && (
                        <p className="text-sm text-gray-500 mt-0.5">
                            {yearString}
                        </p>
                    )}
                </div>

                <span
                    style={{ backgroundColor: badgeBg, color: badgeFg }}
                    className="shrink-0 px-2.5 py-1 rounded text-xs font-bold tracking-wider uppercase"
                >
                    {operator.code}
                </span>
            </div>

            <div className="mt-4 pt-3 border-t border-gray-100 flex items-center justify-between text-xs font-medium text-gray-500 group-hover:text-blue-600 transition-colors">
                <span>View vehicles</span>
                <span aria-hidden="true" className="group-hover:translate-x-0.5 transition-transform">
                    →
                </span>
            </div>
        </Link>
    )
}

export default OperatorCard