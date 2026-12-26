"use client"

import Link from "next/link"
import { useContext } from "react"
import { UserContext } from "../contexts/user"

const TopBar = () => {
    const { user, isLoadingUser, logOut } = useContext(UserContext)
    return (
        <div className="bg-accent flex items-center justify-between p-4">
            <Link href={"/"}>
                <h1 className="font-bold text-xl text-white sm:text-2xl">
                    Transport Tracker
                </h1>
            </Link>
            {isLoadingUser ? (
                <div
                    aria-hidden="true"
                    className="h-[34px] w-16 animate-pulse rounded bg-white/20 sm:h-[38px]"
                />
            ) : user ? (
                <button
                    type="button"
                    className="whitespace-nowrap rounded border border-white/50 px-2 py-2 text-xs text-white hover:bg-white/10 sm:px-3 sm:text-sm hover:cursor-pointer"
                    onClick={logOut}
                >
                    {user.display_name}
                </button>
            ) : (
                <Link
                    href="/login"
                    className="whitespace-nowrap rounded border border-white/50 px-2 py-2 text-xs text-white hover:bg-white/10 sm:px-3 sm:text-sm"
                >
                    Login
                </Link>
            )}
        </div>
    )
}

export default TopBar