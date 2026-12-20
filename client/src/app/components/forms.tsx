"use client"

import {
  Dispatch,
  SetStateAction,
  ChangeEvent,
  KeyboardEvent,
  useState,
  useContext,
} from "react"
import { cardStyle } from "../styles"

interface TextInputProps {
  name?: string
  value: string
  setValue: Dispatch<SetStateAction<string>>
  type: string
  onKeyDown?: (e: KeyboardEvent<HTMLInputElement>) => void
  placeholder?: string
  maxLength?: number
}

export const TextInput = ({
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

interface TextAreaInputProps {
  name?: string
  value: string
  setValue: Dispatch<SetStateAction<string>>
  onKeyDown?: (e: KeyboardEvent<HTMLTextAreaElement>) => void
  maxLength: number
}

export const TextAreaInput = ({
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

const buttonStyle =
  "font-bold text-white p-2 rounded cursor-pointer disabled:cursor-not-allowed"

interface SubmitButtonProps {
  label: string
  isDisabled?: boolean
}

export const SubmitButton = ({
  label,
  isDisabled = false,
}: SubmitButtonProps) => {
  const [isHovered, setIsHovered] = useState(false)
  return (
    <button
      type="submit"
      className={buttonStyle}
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

interface LinkButtonProps {
  label: string
  disabled?: boolean
  onClick: (e: React.MouseEvent) => void
}

export const LinkButton = ({
  label,
  onClick,
  disabled = false,
}: LinkButtonProps) => {
  const [isHovered, setIsHovered] = useState(false)

  return (
    <button
      type="button"
      className={buttonStyle}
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
