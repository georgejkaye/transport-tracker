"use client"

import ErrorCard from "@/app/components/ErrorCard"
import LoadingCards from "@/app/components/LoadingCards"
import { ClientContext } from "@/app/contexts/client"
import Link from "next/link"
import { useContext, useState } from "react"

const PAGE_SIZE = 50

const Page = () => {
    const { client } = useContext(ClientContext)
    const [page, setPage] = useState(1)
    const [includeHistoric, setIncludeHistoric] = useState(false)

    const {
        data: operatorsResponse,
        isLoading,
        error,
    } = client.useQuery("get", "/train/operators", {
        params: {
            query: {
                page,
                size: PAGE_SIZE,
                include_historic: includeHistoric,
            },
        },
    })

    const handleToggleHistoric = (checked: boolean) => {
        setIncludeHistoric(checked)
        setPage(1)
    }

    if (error) {
        return <ErrorCard title="Could not get operators" message="Could not retrieve operators" />
    }

    return (
        <div className="space-y-6">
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

            {isLoading ? (
                <LoadingCards />
            ) : !operatorsResponse || operatorsResponse.items.length === 0 ? (
                <p className="text-sm text-gray-500">No train operators found.</p>
            ) : (
                <>
                    <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
                        {operatorsResponse.items.map((operator) => {
                            const startYear = operator.start_date?.substring(0, 4) ?? ""
                            const endYear = operator.end_date?.substring(0, 4) ?? ""
                            const yearString = startYear || endYear ? `${startYear}-${endYear}` : null

                            const badgeBg = operator.bg_colour ?? "#1f2937"
                            const badgeFg = operator.fg_colour ?? "#ffffff"

                            return (
                                <Link
                                    key={operator.id}
                                    href={`/train/operator/${operator.id}/vehicles`}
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
                        })}
                    </div>

                    {operatorsResponse.meta.total_pages > 1 && (
                        <nav
                            aria-label="Pagination"
                            className="flex items-center justify-between border-t pt-4"
                        >
                            <p className="text-sm text-gray-500">
                                Page <span className="font-medium text-gray-900">{operatorsResponse.meta.page}</span> of{" "}
                                <span className="font-medium text-gray-900">{operatorsResponse.meta.total_pages}</span>
                            </p>

                            <div className="flex items-center gap-2">
                                <button
                                    type="button"
                                    onClick={() => setPage((p) => Math.max(1, p - 1))}
                                    disabled={operatorsResponse.meta.page <= 1}
                                    aria-label="Previous page"
                                    className="px-3 py-2 border border-gray-300 rounded-md text-sm font-medium text-gray-700 bg-white hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-blue-500 transition-colors disabled:bg-gray-50 disabled:text-gray-400 disabled:border-gray-200 disabled:cursor-not-allowed disabled:hover:bg-gray-50"
                                >
                                    Previous
                                </button>
                                <button
                                    type="button"
                                    onClick={() => setPage((p) => Math.min(operatorsResponse.meta.total_pages, p + 1))}
                                    disabled={operatorsResponse.meta.page >= operatorsResponse.meta.total_pages}
                                    aria-label="Next page"
                                    className="px-3 py-2 border border-gray-300 rounded-md text-sm font-medium text-gray-700 bg-white hover:bg-gray-50 focus:outline-none focus:ring-2 focus:ring-blue-500 transition-colors disabled:bg-gray-50 disabled:text-gray-400 disabled:border-gray-200 disabled:cursor-not-allowed disabled:hover:bg-gray-50"
                                >
                                    Next
                                </button>
                            </div>
                        </nav>
                    )}
                </>
            )}
        </div>
    )
}

export default Page
