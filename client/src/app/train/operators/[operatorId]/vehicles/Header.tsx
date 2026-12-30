import { TrainOperatorVehiclesResponse, TrainOperatorVehicleSummary } from "@/app/api/types/train"
import { ClassGroupOption } from "@/app/utils/train/vehicles"

interface HeaderProps {
    operatorVehiclesResponse: TrainOperatorVehiclesResponse | undefined
    searchQuery: string
    setSearchQuery: (searchQuery: string) => void
    selectedClassFilter: string
    setSelectedClassFilter: (selectedClassFilter: string) => void
    filteredVehicles: TrainOperatorVehicleSummary[]
    classGroups: ClassGroupOption[]
}

const Header = ({
    operatorVehiclesResponse,
    searchQuery,
    setSearchQuery,
    selectedClassFilter,
    setSelectedClassFilter,
    filteredVehicles,
    classGroups,
}: HeaderProps) => {
    const startYear = operatorVehiclesResponse?.start_date?.substring(0, 4) ?? ""
    const endYear = operatorVehiclesResponse?.end_date?.substring(0, 4) ?? ""
    const yearString = startYear || endYear ? ` (${startYear}-${endYear})` : ""

    const showClassDropdown =
        classGroups.length > 1 || (classGroups.length === 1 && classGroups[0] && classGroups[0].subclasses.length > 1)

    const hasActiveFilters = searchQuery.trim() !== "" || selectedClassFilter !== "all"

    const handleReset = () => {
        setSearchQuery("")
        setSelectedClassFilter("all")
    }

    return (
        <header className="flex flex-col md:flex-row md:items-center justify-between gap-4 border-b pb-4">
            <div>
                <h1 className="text-2xl font-bold text-gray-900">
                    {operatorVehiclesResponse?.name}
                    {yearString} vehicles
                </h1>
                <p aria-live="polite" className="text-sm text-gray-500">
                    Showing {filteredVehicles.length} of {operatorVehiclesResponse?.vehicles.length ?? 0} vehicles
                </p>
            </div>

            <div role="search" aria-label="Filter operator vehicles" className="flex flex-col sm:flex-row gap-3">
                {showClassDropdown && (
                    <select
                        aria-label="Filter by train class"
                        value={selectedClassFilter}
                        onChange={(e) => setSelectedClassFilter(e.target.value)}
                        className="px-3 py-2 border border-gray-300 rounded-md text-sm bg-white focus:outline-none focus:ring-2 focus:ring-blue-500"
                    >
                        <option value="all">All classes</option>
                        {classGroups.map((group) => (
                            <optgroup key={group.classNo} label={group.label}>
                                <option value={group.value}>{group.label}</option>
                                {group.subclasses.map((sub) => (
                                    <option key={sub.value} value={sub.value}>
                                        {sub.label}
                                    </option>
                                ))}
                            </optgroup>
                        ))}
                    </select>
                )}

                <input
                    type="search"
                    aria-label="Search vehicles"
                    placeholder="Search"
                    value={searchQuery}
                    onChange={(e) => setSearchQuery(e.target.value)}
                    className="px-3 py-2 border border-gray-300 rounded-md text-sm w-full sm:w-64 focus:outline-none focus:ring-2 focus:ring-blue-500"
                />

                <button
                    type="button"
                    onClick={handleReset}
                    disabled={!hasActiveFilters}
                    aria-label="Reset search and class filters"
                    className="px-3 py-2 border border-gray-300 rounded-md text-sm font-medium text-gray-700 bg-white hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-blue-500 transition-colors disabled:bg-gray-50 disabled:text-gray-400 disabled:border-gray-200 disabled:cursor-not-allowed disabled:hover:bg-gray-50"
                >
                    Reset
                </button>
            </div>
        </header>
    )
}

export default Header
