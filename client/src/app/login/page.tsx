"use client"
import { useContext, useState } from "react"
import { Loader } from "../components/Loader"
import { UserContext } from "../contexts/user"
import Link from "next/link"
import { useRouter } from "next/navigation"
import { ClientContext } from "../contexts/client"
import { cardStyle } from "../styles"
import TextInput from "../components/forms/TextInput"
import SubmitButton from "../components/forms/SubmitButton"

interface LoginBoxProps {
  performLogin: (email: string, password: string) => Promise<void>
}

const LoginBox = ({ performLogin }: LoginBoxProps) => {
  const [emailString, setEmailString] = useState("")
  const [passwordString, setPasswordString] = useState("")
  const submitForm = async () => {
    await performLogin(emailString, passwordString)
    setPasswordString("")
  }
  return (
    <form action={submitForm} className="w-full flex flex-col gap-4">
      <div>
        <div>Email</div>
        <div>
          <TextInput
            name="user"
            type="email"
            value={emailString}
            setValue={setEmailString}
          />
        </div>
      </div>
      <div>
        <div>Password</div>
        <div>
          <TextInput
            name="password"
            type="password"
            value={passwordString}
            setValue={setPasswordString}
          />
        </div>
      </div>
      <SubmitButton
        label="Login"
        isDisabled={emailString === "" || passwordString === ""}
      />
    </form>
  )
}

const Page = () => {
  const { user, setToken } = useContext(UserContext)
  const { client } = useContext(ClientContext)

  const router = useRouter()

  const [freshLogin, setFreshLogin] = useState(false)

  const getMessageString = () =>
    user && !freshLogin ? "Already logged in, redirecting you to the home page..." : ""

  const [messageString, setMessageString] = useState(getMessageString)

  const { mutate: postLogin, isPending: postLoginPending, isSuccess: postLoginSuccess, error: postLoginError } =
    client.useMutation("post", "/auth/jwt/login", {
      onSuccess: (response) => {
        setToken(response.access_token)
        setFreshLogin(true)
        setTimeout(() => router.push("/"), 1000)
      },
      onError: (error) => {
      },
    })

  const performLogin = async (email: string, password: string) => {
    const body = {
      grant_type: "password",
      username: email,
      password: password,
      scope: "",
      client_id: "",
      client_secret: "",
    }
    postLogin({
      body,
      headers: { "Content-Type": "application/x-www-form-urlencoded" },
    })
  }
  return (
    <div className="flex flex-col md:w-2/3 lg:w-1/3 md:mx-auto p-4 items-center">
      {postLoginPending ? (
        <Loader />
      ) : postLoginSuccess ? (
        <>
          <div className="w-full p-4 rounded" style={cardStyle}>
            Login successful, redirecting you to the home page...
          </div>
          <Loader />
        </>
      ) : (
        <div className="w-full flex flex-col gap-4">
          <>
            <h2 className="text-2xl font-bold">Login</h2>
            {postLoginError && (
              <div className="p-4 bg-red-300 rounded-lg">
                Could not log in:{" "}
                {!postLoginError.detail
                  ? "Unknown error"
                  : postLoginError.detail === "LOGIN_BAD_CREDENTIALS" ?
                    "invalid credentials" :
                    `${postLoginError.detail}`}
              </div>
            )}
            <LoginBox performLogin={performLogin} />
            <div className="flex flex-col md:flex-row gap-2">
              <Link
                href="/forgot"
                className="font-bold text-blue-500 underline"
              >
                Forgot your password?
              </Link>
            </div>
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
        </div>
      )}
    </div>
  )
}

export default Page
