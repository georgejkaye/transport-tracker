import { PageMetadata } from "@/app/api/types/pagination"

const navigationButtonClassName = "px-3 py-2 border border-gray-300 rounded-md text-sm font-medium text-gray-700 bg-white hover:bg-gray-50 hover:cursor-pointer focus:outline-none focus:ring-2 focus:ring-blue-500 transition-colors disabled:bg-gray-50 disabled:text-gray-400 disabled:border-gray-200 disabled:cursor-not-allowed disabled:hover:bg-gray-50"

interface PageControlProps {
    meta: PageMetadata
    setPage: (set: (currentPage: number) => number) => void
}

const PageControls = ({ meta, setPage }: PageControlProps) => (

    <nav
        aria-label="Pagination"
        className="flex items-center justify-between border-t pt-4"
    >
        <p className="text-sm text-gray-500">
            Page <span className="font-medium text-gray-900">{meta.page}</span> of{" "}
            <span className="font-medium text-gray-900">{meta.total_pages}</span>
        </p>

        <div className="flex items-center gap-2">
            <button
                type="button"
                onClick={() => setPage((p) => Math.max(1, p - 1))}
                disabled={meta.page <= 1}
                aria-label="Previous page"
                className={navigationButtonClassName}
            >
                Previous
            </button>
            <button
                type="button"
                onClick={() => setPage((p) => Math.min(meta.total_pages, p + 1))}
                disabled={meta.page >= meta.total_pages}
                aria-label="Next page"
                className={navigationButtonClassName}
            >
                Next
            </button>
        </div>
    </nav>
)

export default PageControls