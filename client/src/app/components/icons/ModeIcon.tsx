import { FaBusSimple, FaTrain } from "react-icons/fa6"

type Mode = "train" | "bus"

interface ModeIconProps {
    type: Mode
    className?: string
}

const MODE_ICON_CONFIG = {
    train: {
        Icon: FaTrain,
        colours: "bg-blue-100 text-blue-600",
    },
    bus: {
        Icon: FaBusSimple,
        colours: "bg-emerald-100 text-emerald-600",
    },
} as const

const ModeIcon = ({ type, className = "" }: ModeIconProps) => {
    const { Icon, colours } = MODE_ICON_CONFIG[type]

    return (
        <span className={`flex h-10 w-10 items-center justify-center rounded-lg ${colours} ${className}`}>
            <Icon className="h-5 w-5" aria-hidden="true" />
        </span>
    )
}

export default ModeIcon