import { TrainOperatorSummaryPage } from "@/app/api/types/train"

interface HeaderProps {
    isLoading: boolean
    operatorsResponse: TrainOperatorSummaryPage | undefined
    includeHistoric: boolean
    handleToggleHistoric: (checked: boolean) => void
}

const Header = ({ isLoading, operatorsResponse, includeHistoric, handleToggleHistoric }: HeaderProps) => {
    return (
        <header className="flex flex-col sm:flex-row sm:items-center justify-between gap-4 border-b pb-4">
            <div>
                <h1 className="text-2xl font-bold text-gray-900">Train operators</h1>
                <p aria-live="polite" className="text-sm text-gray-500">
                    {isLoading
                        ? "Loading operators..."
                        : `Showing ${operatorsResponse?.items.length ?? 0} of ${operatorsResponse?.meta.count ?? 0} operators`}
                </p>
            </div>

            <label
                htmlFor="include-historic"
                className="inline-flex items-center gap-2 text-sm font-medium text-gray-700 cursor-pointer select-none"
            >
                <input
                    id="include-historic"
                    type="checkbox"
                    checked={includeHistoric}
                    onChange={(e) => handleToggleHistoric(e.target.checked)}
                    className="h-4 w-4 rounded border-gray-300 text-blue-600 focus:ring-2 focus:ring-blue-500 cursor-pointer"
                />
                Include historic operators
            </label>
        </header>

    )
}

export default Header