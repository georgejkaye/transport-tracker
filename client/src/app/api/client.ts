import createFetchClient from "openapi-fetch"

import type { paths } from "./api"

export const fetchClient = createFetchClient<paths>({
  baseUrl: "/api",
})

export default fetchClient
