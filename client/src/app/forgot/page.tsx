"use client"
import { ReactNode, useContext, useState } from "react"
import { SubmitButton, TextInput } from "../components/forms"
import Link from "next/link"
import { Loader } from "../components/Loader"
import { ClientContext } from "../contexts/client"
import { cardStyle } from "../styles"

const Page = () => {
    const { client } = useContext(ClientContext)

    const [requestEmail, setRequestEmail] = useState("")
    const [emailString, setEmailString] = useState("")
    const [requestMade, setRequestMade] = useState(false)
    const [messageContent, setMessageContent] = useState<ReactNode>(undefined)

    const { mutate: postForgotPassword, isPending: isPendingForgot } =
        client.useMutation("post", "/auth/forgot-password")

    const performResetPasswordRequest = async () => {
        postForgotPassword(
            { body: { email: emailString } },
            {
                onSuccess: () => {
                    setRequestEmail(emailString)
                    setRequestMade(true)
                    setEmailString("")
                    setMessageContent(
                        <>If it is on our systems, an email has been sent to{" "}
                            <b>{requestEmail}</b> containing details on how to reset your
                            password.</>

                    )
                },
                onError: (e) => {
                    setMessageContent(
                        <>An error occurred: {e.detail ? e.detail : e}</>
                    )
                }
            },
        )
    }
    return (
        <div className="flex flex-col md:w-1/2 lg:w-1/3 md:mx-auto p-4 items-center">
            {isPendingForgot ? (
                <Loader />
            ) : (
                <form
                    action={performResetPasswordRequest}
                    className="w-full flex flex-col gap-4"
                >
                    <>
                        <h2 className="text-2xl font-bold">Reset your password</h2>
                        {messageContent && (
                            <div className="p-4 rounded-lg" style={cardStyle}>
                                {messageContent}
                            </div>
                        )}
                        <label htmlFor="user">Email address</label>
                        <TextInput
                            name="user"
                            type="email"
                            value={emailString}
                            setValue={setEmailString}
                        />
                        <SubmitButton
                            label="Request password reset"
                            isDisabled={emailString === ""}
                        />
                        <div className="flex flex-col md:flex-row gap-2">
                            <span>Don&apos;t have an account?</span>
                            <Link
                                href="/register"
                                className="font-bold text-blue-500 underline"
                            >
                                Click here to register.
                            </Link>
                        </div>
                    </>
                </form>
            )}
        </div>
    )
}

export default Page
