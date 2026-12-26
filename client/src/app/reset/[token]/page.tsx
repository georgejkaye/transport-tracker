"use client"

import { ClientContext } from "@/app/contexts/client"
import { Loader } from "@/app/components/Loader"
import { use, useContext, useState } from "react"
import SubmitButton from "@/app/components/forms/SubmitButton"
import TextInput from "@/app/components/forms/TextInput"

const Page = ({ params }: { params: Promise<{ token: string }> }) => {
  const { token } = use(params)
  const { client } = useContext(ClientContext)

  const [errorString, setErrorString] = useState("")
  const [successString, setSuccessString] = useState("")
  const [newPasswordString, setNewPasswordString] = useState("")
  const [confirmNewPasswordString, setConfirmNewPasswordString] = useState("")

  const { mutate: postResetPassword, isPending: isPendingReset } =
    client.useMutation("post", "/auth/reset-password")

  const performResetPassword = async () => {
    if (newPasswordString !== confirmNewPasswordString) {
      setErrorString("Passwords do not match.")
    } else {
      postResetPassword(
        { body: { token, password: newPasswordString } },
        {
          onSuccess: () => {
            setSuccessString(
              "Password reset successful! You can now log in with your email and password.",
            )
            setErrorString("")
          },
          onError: (error) => {
            if (error.detail === "RESET_PASSWORD_BAD_TOKEN") {
              setErrorString("Password reset failed: invalid token")
            } else {
              setErrorString(`Password reset failed: ${error.detail}`)
            }
            setSuccessString("")
          },
        },
      )
    }
  }

  return (
    <div className="md:w-1/2 lg:w-1/3 mx-auto flex flex-col items-center p-4">
      {isPendingReset ? (
        <Loader />
      ) : (
        <div className="w-full flex flex-col gap-4">
          <h2 className="font-bold text-2xl">Reset your password</h2>
          {errorString !== "" && (
            <div className="w-full bg-red-200 p-4 rounded">{errorString}</div>
          )}
          {successString !== "" && (
            <div className="w-full bg-green-200 p-4 rounded">
              {successString}
            </div>
          )}
          {!successString && (
            <form action={performResetPassword} className="flex flex-col gap-4">
              <div>
                <label htmlFor="password">New password</label>
                <TextInput
                  name="password"
                  type="password"
                  value={newPasswordString}
                  setValue={setNewPasswordString}
                />
              </div>
              <div>
                <label htmlFor="confirm-password">Confirm new password</label>
                <TextInput
                  name="confirm-password"
                  type="password"
                  value={confirmNewPasswordString}
                  setValue={setConfirmNewPasswordString}
                />
              </div>
              <SubmitButton label="Reset password" />
            </form>
          )}
        </div>
      )}
    </div>
  )
}

export default Page
