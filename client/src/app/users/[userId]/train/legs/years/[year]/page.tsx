"use client"

import { Loader } from "@/app/loader"
import { TotalLegStats, LegList, LegMap } from "../../core"
import { use, useContext } from "react"
import { ClientContext } from "@/app/contexts/client"

const Page = (props: { params: Promise<{ userId: string; year: string }> }) => {
  const params = use(props.params)
  const { client } = useContext(ClientContext)
  let { userId, year } = params
  const { data: legs } = client.useQuery(
    "get",
    "/users/{user_id}/train/legs/years/{year}",
    { params: { path: { user_id: parseInt(userId), year: parseInt(year) } } },
  )

  return (
    <div>
      {legs === undefined ? (
        <Loader />
      ) : (
        <div className="flex flex-col gap-4">
          <TotalLegStats legs={legs.items ?? []} />
          <LegMap userId={parseInt(userId)} />
          <LegList userId={parseInt(userId)} legs={legs.items ?? []} />
        </div>
      )}
    </div>
  )
}

export default Page
