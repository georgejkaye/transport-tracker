export const StatsSkeleton = () => {
    return (
        <div className="grid grid-cols-1 gap-4 sm:grid-cols-2" aria-busy="true">
            <div className="h-28 animate-pulse rounded-xl bg-slate-100" />
            <div className="h-28 animate-pulse rounded-xl bg-slate-100" />
        </div>
    )
}
