import { isNumber } from "@/app/utils/number"
import { notFound } from "next/navigation"
import Content from "./Content"

const Page = async (props: { params: Promise<{ operatorId: string }> }) => {
    const { operatorId } = await props.params
    return !isNumber(operatorId) ? notFound() : <Content operatorId={Number(operatorId)} />
}

export default Page
