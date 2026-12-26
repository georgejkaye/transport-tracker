import { cardStyle } from "@/app/styles"
import { useState } from "react"
import { buttonClassName } from "./Buttons"

interface SubmitButtonProps {
    label: string
    isDisabled?: boolean
}

const SubmitButton = ({
    label,
    isDisabled = false,
}: SubmitButtonProps) => {
    const [isHovered, setIsHovered] = useState(false)
    return (
        <button
            type="submit"
            className={buttonClassName}
            style={{
                backgroundColor: !isHovered && !isDisabled
                    ? cardStyle.backgroundColor
                    : `color-mix(in oklab, ${cardStyle.backgroundColor} 90%, white)`,
                color: cardStyle.color,
            }}
            disabled={isDisabled}
            onMouseEnter={() => setIsHovered(true)}
            onMouseLeave={() => setIsHovered(false)}
        >
            {label}
        </button>
    )
}

export default SubmitButton