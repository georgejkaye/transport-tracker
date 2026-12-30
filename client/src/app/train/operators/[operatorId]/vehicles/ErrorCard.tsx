import { ErrorResponseUnion } from "@/app/utils/response"

interface ErrorCardProps {
    operatorId: number
    error: ErrorResponseUnion
}

const ErrorCard = ({ operatorId, error }: ErrorCardProps) => {
    const [title, message] =
        error.detail === "Not Found"
            ? ["Operator not found", `Operator ${operatorId} does not exist`]
            : ["Failed to load operator vehicles", `Could not retrieve vehicles for operator ${operatorId}`]

    return (
        <div className="max-w-7xl mx-auto p-6">
            <div className="p-4 rounded-lg bg-red-50 border border-red-200 text-red-700">
                <h2 className="font-semibold">{title}</h2>
                <p className="text-sm mt-1">{message}</p>
            </div>
        </div>
    )
}

export default ErrorCard