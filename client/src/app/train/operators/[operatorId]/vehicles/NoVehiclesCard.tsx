interface NoVehiclesCardProps {
    searchQuery: string
    selectedClassFilter: string
}

const NoVehiclesCard = ({ searchQuery, selectedClassFilter }: NoVehiclesCardProps) => (
    <div className="text-center py-12 bg-gray-50 rounded-lg border border-dashed border-gray-300">
        <p className="text-gray-500">
            {searchQuery || selectedClassFilter !== "all"
                ? "No vehicles match your current filters."
                : "No vehicles found for this operator."}
        </p>
    </div>)

export default NoVehiclesCard