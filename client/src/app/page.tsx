"use client"

import { useContext } from "react"
import { ClientContext } from "./contexts/client"
import { UserContext } from "./contexts/user"
import { HomeHeader } from "./components/home/HomeHeader"
import { LoggedOutPrompt } from "./components/home/LoggedOutPrompt"
import { StatsError } from "./components/home/StatsError"
import { StatsGrid } from "./components/home/StatsGrid"
import { StatsSkeleton } from "./components/home/StatsSkeleton"

const Page = () => {
    const { client } = useContext(ClientContext)
    const { user, isLoadingUser, isHydrated } = useContext(UserContext)

    const isAuthReady = isHydrated && !isLoadingUser

    const {
        data: userStats,
        isLoading: isLoadingStats,
        isError: isStatsError,
        refetch: refetchStats,
        isRefetching: isRefetchingStats,
    } = client.useQuery(
        "get",
        "/users/{user_id}/home",
        { params: { path: { user_id: user?.user_id ?? -1 } } },
        { enabled: isAuthReady && Boolean(user) }
    )

    const showSkeleton = !isAuthReady || (Boolean(user) && isLoadingStats)

    return (
        <main className="mx-auto max-w-2xl px-4 py-12 sm:px-6 lg:px-8">
            <HomeHeader
                displayName={isAuthReady && user ? user.display_name : undefined}
                firstRecording={userStats?.first_recording}
            />
            {showSkeleton && <StatsSkeleton />}
            {isAuthReady && !user && <LoggedOutPrompt />}
            {isAuthReady && user && isStatsError && (
                <StatsError
                    onRetry={() => refetchStats()}
                    isRetrying={isRefetchingStats}
                />
            )}
            {isAuthReady && user && userStats && !isStatsError && (
                <StatsGrid
                    trainCount={userStats.train_count}
                    busCount={userStats.bus_count}
                />
            )}
        </main>
    )
}

export default Page
