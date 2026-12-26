"use client"

import {
  createContext,
  useState,
  PropsWithChildren,
  useEffect,
  useContext,
  useSyncExternalStore,
  useCallback,
  useMemo,
} from "react"
import { ClientContext } from "./client"
import { TransportUserSummary } from "../utils/user"
import { useQueryClient } from "@tanstack/react-query"

const subscribe = (callback: () => void) => {
  window.addEventListener("storage", callback)
  return () => window.removeEventListener("storage", callback)
}

export const UserContext = createContext({
  token: undefined as string | undefined,
  user: undefined as TransportUserSummary | undefined,
  setToken: (() => undefined) as ((token: string) => void),
  logOut: () => { },
  fetchUser: () => { },
  isLoadingUser: true,
  isHydrated: false
})

export const UserProvider = ({ children }: PropsWithChildren) => {
  const { client } = useContext(ClientContext)
  const queryClient = useQueryClient()

  const isHydrated = useSyncExternalStore(
    () => () => { }, () => true, () => false
  )

  const token = useSyncExternalStore(subscribe, () => {
    var tokenValue = localStorage.getItem("token")
    return tokenValue == null ? undefined : tokenValue
  }, () => undefined)

  const hasToken = Boolean(token)

  const updateToken = (token: string | undefined) => {
    if (token) {
      localStorage.setItem("token", token)
    } else {
      localStorage.removeItem("token")
    }

    window.dispatchEvent(new Event("storage"))
  }

  const setToken = useCallback((newToken: string | undefined) => updateToken(newToken), [])
  const logOut = useCallback(() => {
    updateToken(undefined)
    queryClient.removeQueries()
  }, [queryClient])

  useEffect(() => {
    if (isHydrated && !hasToken) {
      queryClient.removeQueries
        ()
    }
  }, [isHydrated, hasToken, queryClient])

  const {
    data,
    isLoading,
    isError,
    refetch: fetchUser,
    isRefetching,
  } = client.useQuery(
    "get",
    "/auth/me",
    {
      headers: { Authorization: `Bearer ${token}` },
    },
    { refetchOnMount: false, enabled: hasToken, retry: false },
  )

  useEffect(() => {
    if (isError && hasToken) {
      logOut()
    }
  }, [isError, hasToken, logOut])

  const contextValue = useMemo(
    () => ({
      token,
      user: hasToken ? data : undefined,
      fetchUser,
      setToken,
      isLoadingUser: !isHydrated || (hasToken && (isLoading || isRefetching)),
      isHydrated,
      logOut,
    }),
    [
      token,
      hasToken,
      data,
      fetchUser,
      setToken,
      isHydrated,
      isLoading,
      isRefetching,
      logOut,
    ],
  )

  return (
    <UserContext.Provider value={contextValue}>
      {children}
    </UserContext.Provider>)
}
