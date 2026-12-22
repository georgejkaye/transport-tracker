import { Dispatch, SetStateAction, ChangeEvent, KeyboardEvent } from "react"

interface TextAreaInputProps {
  name?: string
  value: string
  setValue: Dispatch<SetStateAction<string>>
  onKeyDown?: (e: KeyboardEvent<HTMLTextAreaElement>) => void
  maxLength: number
}

const TextAreaInput = ({
  name,
  value,
  setValue,
  onKeyDown,
  maxLength,
}: TextAreaInputProps) => {
  const inputStyle =
    "w-full text-lg p-2 rounded border-2 border-gray-400 bg-white"
  const onChange = (e: ChangeEvent<HTMLTextAreaElement>) => {
    setValue(e.target.value)
  }
  return (
    <textarea
      name={name ? name : ""}
      className={inputStyle}
      value={value}
      onChange={onChange}
      onKeyDown={onKeyDown}
      maxLength={maxLength}
    />
  )
}

export default TextAreaInput