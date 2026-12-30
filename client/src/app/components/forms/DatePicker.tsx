interface DatePickerProps {
    id: string
    label: string
    value: string
    onChange: (date: string) => void
    min?: string
    max?: string
    disabled?: boolean
    hideLabel?: boolean
}

const DatePicker = ({
    id,
    label,
    value,
    onChange,
    min,
    max,
    disabled = false,
    hideLabel = false,
}: DatePickerProps) => {
    return (
        <div className="flex items-center gap-2">
            <label
                htmlFor={id}
                className={hideLabel ? "sr-only" : "text-sm font-medium text-gray-700 whitespace-nowrap"}
            >
                {label}
            </label>
            <input
                id={id}
                type="date"
                value={value}
                min={min}
                max={max}
                disabled={disabled}
                onChange={(e) => onChange(e.target.value)}
                className="px-3 py-2 border border-gray-300 rounded-md text-sm text-gray-700 bg-white focus:outline-none focus:ring-2 focus:ring-blue-500 transition-colors disabled:bg-gray-50 disabled:text-gray-400 disabled:border-gray-200 disabled:cursor-not-allowed"
            />
        </div>
    )
}

export default DatePicker