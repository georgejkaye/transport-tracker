import { FaArrowRotateRight, FaCircleExclamation } from "react-icons/fa6"

interface StatsErrorProps {
    onRetry: () => void
    isRetrying?: boolean
}

export const StatsError = ({ onRetry, isRetrying = false }: StatsErrorProps) => {
    return (
        <div
            role="alert"
            className="rounded-xl border border-red-200 bg-red-50/70 p-6 text-center"
        >
            <div className="mx-auto mb-3 flex h-10 w-10 items-center justify-center rounded-lg bg-red-100 text-red-600">
                <FaCircleExclamation className="h-5 w-5" aria-hidden="true" />
            </div>
            <h2 className="text-base font-semibold text-slate-900">
                Couldn&apos;t load your journey stats
            </h2>
            <p className="mx-auto mt-1 max-w-sm text-sm text-slate-600">
                Something went wrong while fetching your data. Please try again.
            </p>
            <div className="mt-5">
                <button
                    type="button"
                    onClick={onRetry}
                    disabled={isRetrying}
                    className="inline-flex items-center gap-2 rounded-lg border border-red-200 bg-white px-4 py-2 text-sm font-medium text-red-700 shadow-sm transition hover:bg-red-50 focus:outline-none focus:ring-2 focus:ring-red-500 focus:ring-offset-2 disabled:cursor-not-allowed disabled:opacity-60"
                >
                    <FaArrowRotateRight
                        className={`h-3.5 w-3.5 ${isRetrying ? "animate-spin" : ""}`}
                        aria-hidden="true"
                    />
                    {isRetrying ? "Retrying..." : "Try again"}
                </button>
            </div>
        </div>
    )
}
