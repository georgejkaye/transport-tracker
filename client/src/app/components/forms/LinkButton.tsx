import { cardStyle } from "@/app/styles"
import { useState } from "react"
import { buttonClassName } from "./Buttons"

interface LinkButtonProps {
    label: string
    disabled?: boolean
    onClick: (e: React.MouseEvent) => void
}

const LinkButton = ({
    label,
    onClick,
    disabled = false,
}: LinkButtonProps) => {
    const [isHovered, setIsHovered] = useState(false)

    return (
        <button
            type="button"
            className={buttonClassName}
            style={{
                backgroundColor: !isHovered
                    ? cardStyle.backgroundColor
                    : `color-mix(in oklab, ${cardStyle.backgroundColor} 80%, white)`,
                color: cardStyle.color,
            }}
            disabled={disabled}
            onClick={onClick}
            onMouseEnter={() => setIsHovered(true)}
            onMouseLeave={() => setIsHovered(false)}
        >
            {label}
        </button>
    )
}

export default LinkButton