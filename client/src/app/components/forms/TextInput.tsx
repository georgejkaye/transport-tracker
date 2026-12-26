import { Dispatch, SetStateAction, ChangeEvent, KeyboardEvent } from "react"

interface TextInputProps {
    name?: string
    value: string
    setValue: Dispatch<SetStateAction<string>>
    type: string
    onKeyDown?: (e: KeyboardEvent<HTMLInputElement>) => void
    placeholder?: string
    maxLength?: number
}

const TextInput = ({
    name,
    value,
    setValue,
    type,
    onKeyDown,
    placeholder = "",
    maxLength,
}: TextInputProps) => {
    const inputStyle =
        "w-full text-lg p-2 rounded border-2 border-gray-400 bg-white"
    const onChange = (e: ChangeEvent<HTMLInputElement>) => {
        setValue(e.target.value)
    }
    return (
        <input
            name={name ? name : ""}
            type={type}
            className={inputStyle}
            value={value}
            onChange={onChange}
            onKeyDown={onKeyDown}
            placeholder={placeholder}
            maxLength={maxLength}
        />
    )
}

export default TextInput