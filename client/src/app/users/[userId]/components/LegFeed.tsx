import client from "@/app/api/client"

import {
  AttributionControl,
  Layer,
  Map,
  Source,
} from "react-map-gl/maplibre"
import { getLongDateAndTime } from "@/app/utils/datetime"
import { getDelayString } from "@/app/utils/delay"
import { getMilesAndChainsStringFromNumber } from "@/app/utils/distance"
import { getDurationStringFromString } from "@/app/utils/duration"
import { TrainLegSummary } from "@/app/api/types/train"
import { FaTrain } from "react-icons/fa6"
import {
  getBoundingBoxForFeatureCollection,
  getFeatureCollection,
} from "@/app/utils/map"
import { Loader } from "@/app/loader"
import { Fragment, useContext } from "react"
import { ClientContext } from "@/app/contexts/client"

interface LegFeedItemMapProps {
  userId: number
  leg: TrainLegSummary
}

const lineLayer = {
  id: "line",
  source: "geometry",
  paint: {
    "line-width": 5,
    "line-color": "#003366",
  },
}

const boundingBoxPadding = 0.1

const LegFeedItemMap = ({ userId, leg }: LegFeedItemMapProps) => {
  const { client } = useContext(ClientContext)
  let { data, isLoading } = client.useQuery(
    "get",
    "/users/{user_id}/train/legs/geometries/{leg_id}",
    {
      params: {
        path: {
          user_id: userId,
          leg_id: leg.train_leg_id,
        },
      },
    },
  )
  let featureCollection = data?.geometry
    ? getFeatureCollection(data?.geometry, "#0c0040")
    : undefined
  let bounds = featureCollection
    ? getBoundingBoxForFeatureCollection(featureCollection)
    : undefined

  let windowWidth = window.innerWidth
  let width = windowWidth < 1024 ? "calc(100vw - 60px)" : "1000"
  let viewState = bounds && {
    bounds: [
      bounds.minLng - boundingBoxPadding,
      bounds.minLat - boundingBoxPadding,
      bounds.maxLng + boundingBoxPadding,
      bounds.maxLat + boundingBoxPadding,
    ],
  }

  return isLoading ? (
    <Loader />
  ) : (
    <div className="overflow-hidden">
      {viewState && (
        <Map
          attributionControl={false}
          interactive={false}
          style={{ height: 400, width }}
          {...viewState}
          mapStyle={"https://tiles.openfreemap.org/styles/bright"}
        >
          {featureCollection &&
            <Source id="lines" type="geojson" data={featureCollection}>
              <Layer type="line" {...lineLayer} />
            </Source>}
          <AttributionControl compact={true} />
        </Map>
      )}
    </div>
  )
}

interface LegFeedItemProps {
  userId: number
  leg: TrainLegSummary
}

const LegFeedItem = ({ userId, leg }: LegFeedItemProps) => {
  return (
    <div className="shadow-lg p-4 flex flex-col gap-2">
      <div className="text-sm text-gray-600">
        {getLongDateAndTime(leg.board_datetime)}
      </div>
      <div className="font-bold text-xl flex flex-row gap-2 items-center">
        <FaTrain />
        {leg.board_station.station_name} to {leg.alight_station.station_name}
      </div>
      <div className="flex flex-row gap-4">
        <div>{leg.operator.code}</div>
        <div>
          {leg.distance &&
            getMilesAndChainsStringFromNumber(parseFloat(leg.distance))}
        </div>
        <div>{leg.duration && getDurationStringFromString(leg.duration)}</div>
        {leg.delay !== null && leg.delay !== 0 && (
          <div>{getDelayString(leg.delay)} </div>
        )}
      </div>
      <LegFeedItemMap userId={userId} leg={leg} />
    </div>
  )
}

interface LegFeedProps {
  userId: number
}

const LegFeed = ({ userId }: LegFeedProps) => {
  const { client } = useContext(ClientContext)
  const { data, fetchNextPage, hasNextPage, isFetching } =
    client.useInfiniteQuery(
      "get",
      "/users/{user_id}/train/legs",
      {
        params: {
          path: {
            user_id: userId,
          },
        },
      },
      {
        pageParamName: "page",
        getNextPageParam: (lastPage) =>
          lastPage.links.next ? `${lastPage.meta.page + 1}` : undefined,
        initialPageParam: 1,
      },
    )
  return (
    <div className="flex flex-col gap-4">
      <div className="flex flex-col gap-2">
        {data?.pages.map((page) => (
          <Fragment key={page.meta.page}>
            {page.items.map((leg) => (
              <LegFeedItem
                userId={userId}
                leg={leg}
                key={leg.train_leg_id}
              />
            ))}
          </Fragment>
        ))}
      </div>
      {hasNextPage && (
        <button onClick={() => fetchNextPage()} disabled={isFetching}>
          {isFetching ? "Loading..." : "Load more"}
        </button>
      )}
    </div>
  )
}

export default LegFeed
