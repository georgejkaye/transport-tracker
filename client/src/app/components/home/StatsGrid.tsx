import { ReactNode } from "react"
import { FaBusSimple, FaTrain } from "react-icons/fa6"

interface StatCardProps {
    label: string
    count: number
    icon: ReactNode
    badgeClassName: string
}

const StatCard = ({ label, count, icon, badgeClassName }: StatCardProps) => (
    <div className="rounded-xl border border-slate-200 bg-white p-6 shadow-sm transition hover:shadow-md">
        <div className="flex items-center justify-between">
            <span className="text-sm font-medium text-slate-500">{label}</span>
            <span className={`flex h-9 w-9 items-center justify-center rounded-lg ${badgeClassName}`}>
                {icon}
            </span>
        </div>
        <p className="mt-4 text-3xl font-bold text-slate-900">{count}</p>
    </div>
)

interface StatsGridProps {
    trainCount?: number | null
    busCount?: number | null
}

export const StatsGrid = ({ trainCount, busCount }: StatsGridProps) => {
    return (
        <div className="grid grid-cols-1 gap-4 sm:grid-cols-2">
            <StatCard
                label="Train Journeys"
                count={trainCount ?? 0}
                icon={<FaTrain className="h-4 w-4" aria-hidden="true" />}
                badgeClassName="bg-blue-50 text-blue-600"
            />
            <StatCard
                label="Bus Journeys"
                count={busCount ?? 0}
                icon={<FaBusSimple className="h-4 w-4" aria-hidden="true" />}
                badgeClassName="bg-emerald-50 text-emerald-600"
            />
        </div>
    )
}
