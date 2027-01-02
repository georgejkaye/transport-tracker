import { TrainOperatorVehiclesResponse, TrainOperatorVehicleSummary } from "@/app/api/types/train"
import DatePicker from "@/app/components/forms/DatePicker"
import { ClassGroupOption } from "@/app/utils/train/vehicles"

export type SeenStatusFilter = "all" | "seen" | "unseen"

interface HeaderProps {
    operatorVehiclesResponse: TrainOperatorVehiclesResponse | undefined
    searchQuery: string
    setSearchQuery: (searchQuery: string) => void
    selectedClassFilter: string
    setSelectedClassFilter: (selectedClassFilter: string) => void
    seenFilter: SeenStatusFilter
    setSeenFilter: (seenFilter: SeenStatusFilter) => void
    startDate: string
    setStartDate: (startDate: string) => void
    endDate: string
    setEndDate: (endDate: string) => void
    filteredVehicles: TrainOperatorVehicleSummary[]
    classGroups: ClassGroupOption[]
    userCount?: number
}

const toInputDateString = (date: Date = new Date()): string => {
    const year = date.getFullYear()
    const month = String(date.getMonth() + 1).padStart(2, "0")
    const day = String(date.getDate()).padStart(2, "0")
    return `${year}-${month}-${day}`
}

const Header = ({
    operatorVehiclesResponse,
    searchQuery,
    setSearchQuery,
    selectedClassFilter,
    setSelectedClassFilter,
    seenFilter,
    setSeenFilter,
    startDate,
    setStartDate,
    endDate,
    setEndDate,
    filteredVehicles,
    classGroups,
    userCount,
}: HeaderProps) => {
    const today = toInputDateString()

    const startYear = operatorVehiclesResponse?.start_date?.substring(0, 4) ?? ""
    const endYear = operatorVehiclesResponse?.end_date?.substring(0, 4) ?? ""
    const yearString = startYear || endYear ? ` (${startYear}-${endYear})` : ""

    const totalVehicles = operatorVehiclesResponse?.vehicles.length ?? 0
    const touchedPercentage =
        userCount !== undefined && totalVehicles > 0
            ? Math.round((userCount / totalVehicles) * 100)
            : null

    const showClassDropdown =
        classGroups.length > 1 || (classGroups.length === 1 && classGroups[0] && classGroups[0].subclasses.length > 1)

    const hasActiveFilters =
        searchQuery.trim() !== "" ||
        selectedClassFilter !== "all" ||
        seenFilter !== "all" ||
        startDate !== today ||
        endDate !== today

    const handleStartDateChange = (newStart: string) => {
        setStartDate(newStart)
        if (newStart && endDate && newStart > endDate) {
            setEndDate(newStart)
        }
    }

    const handleEndDateChange = (newEnd: string) => {
        setEndDate(newEnd)
        if (newEnd && startDate && newEnd < startDate) {
            setStartDate(newEnd)
        }
    }

    const handleReset = () => {
        setSearchQuery("")
        setSelectedClassFilter("all")
        setSeenFilter("all")
        setStartDate(today)
        setEndDate(today)
    }

    return (
        <header className="flex flex-col xl:flex-row xl:items-center justify-between gap-4 border-b pb-4">
            <div className="shrink-0">
                <h1 className="text-2xl font-bold text-gray-900">
                    {operatorVehiclesResponse?.name}
                    {yearString} vehicles
                </h1>
                <div aria-live="polite" className="flex flex-wrap items-center gap-x-2 text-sm text-gray-500">
                    <span>
                        Showing {filteredVehicles.length} of {totalVehicles} vehicles
                    </span>
                    {userCount !== undefined && (
                        <>
                            <span aria-hidden="true">•</span>
                            <span className="font-medium text-blue-600">
                                {userCount} / {totalVehicles} seen
                                {touchedPercentage !== null && ` (${touchedPercentage}%)`}
                            </span>
                        </>
                    )}
                </div>
            </div>

            <div
                role="search"
                aria-label="Filter operator vehicles"
                className="flex flex-wrap items-center gap-3"
            >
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

                {userCount !== undefined && (
                    <select
                        aria-label="Filter by seen status"
                        value={seenFilter}
                        onChange={(e) => setSeenFilter(e.target.value as SeenStatusFilter)}
                        className="px-3 py-2 border border-gray-300 rounded-md text-sm bg-white focus:outline-none focus:ring-2 focus:ring-blue-500"
                    >
                        <option value="all">All status</option>
                        <option value="seen">Seen</option>
                        <option value="unseen">Unseen</option>
                    </select>
                )}

                <div className="flex flex-wrap sm:flex-nowrap items-center gap-3">
                    <DatePicker
                        id="filter-start-date"
                        label="From"
                        value={startDate}
                        onChange={handleStartDateChange}
                    />

                    <DatePicker
                        id="filter-end-date"
                        label="To"
                        value={endDate}
                        onChange={handleEndDateChange}
                    />
                </div>

                <div className="flex items-center gap-3 w-full sm:w-auto">
                    <input
                        type="search"
                        aria-label="Search vehicles"
                        placeholder="Search"
                        value={searchQuery}
                        onChange={(e) => setSearchQuery(e.target.value)}
                        className="px-3 py-2 border border-gray-300 rounded-md text-sm flex-1 sm:w-56 focus:outline-none focus:ring-2 focus:ring-blue-500"
                    />

                    <button
                        type="button"
                        onClick={handleReset}
                        disabled={!hasActiveFilters}
                        aria-label="Reset all filters"
                        className="px-3 py-2 border border-gray-300 rounded-md text-sm font-medium text-gray-700 bg-white hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-blue-500 transition-colors shrink-0 disabled:bg-gray-50 disabled:text-gray-400 disabled:border-gray-200 disabled:cursor-not-allowed disabled:hover:bg-gray-50"
                    >
                        Reset
                    </button>
                </div>
            </div>
        </header>
    )
}

export default Header
