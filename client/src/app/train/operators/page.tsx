"use client"

import ErrorCard from "@/app/components/ErrorCard"
import LoadingCards from "@/app/components/LoadingCards"
import { ClientContext } from "@/app/contexts/client"
import { useContext, useState } from "react"
import Header from "./Header"
import PageControls from "@/app/components/pagination/PageControls"
import OperatorCard from "./OperatorCard"

const PAGE_SIZE = 24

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
            <Header
                isLoading={isLoading}
                operatorsResponse={operatorsResponse}
                includeHistoric={includeHistoric}
                handleToggleHistoric={handleToggleHistoric}
            />
            {isLoading ? (
                <LoadingCards />
            ) : !operatorsResponse || operatorsResponse.items.length === 0 ? (
                <p className="text-sm text-gray-500">No train operators found.</p>
            ) : (
                <>
                    <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
                        {operatorsResponse.items.map(
                            (operator) => <OperatorCard key={operator.id} operator={operator} />)}
                    </div>

                    {operatorsResponse.meta.total_pages > 1 && (
                        <PageControls meta={operatorsResponse.meta} setPage={setPage} />
                    )}
                </>
            )}
        </div>
    )
}

export default Page
