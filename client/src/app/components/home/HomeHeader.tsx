import { getLongDate } from "../../utils/datetime"

interface HomeHeaderProps {
    displayName?: string
    firstRecording?: string | null
}

export const HomeHeader = ({ displayName, firstRecording }: HomeHeaderProps) => {
    return (
        <header className="mb-8">
            <h1 className="text-3xl font-bold tracking-tight text-slate-900 sm:text-4xl">
                Hello{displayName ? `, ${displayName}` : ""}!
            </h1>
            {firstRecording && (
                <p className="mt-2 text-sm text-slate-500">
                    Tracking journeys since{" "}
                    <span className="font-medium text-slate-700">
                        {getLongDate(firstRecording)}
                    </span>
                </p>
            )}
        </header>
    )
}
