const LoadingCards = () => {
    return (
        <div className="max-w-7xl mx-auto p-6">
            <div className="h-8 w-48 bg-gray-200 rounded animate-pulse mb-6" />
            <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
                {[...Array(6)].map((_, i) => (
                    <div key={i} className="h-44 bg-gray-100 rounded-lg border border-gray-200 animate-pulse" />
                ))}
            </div>
        </div>
    )
}

export default LoadingCards