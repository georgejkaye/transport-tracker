import { components } from "../api/api"

export type FastapiErrorResponse =
  | {
      loc: (string | number)[]
      msg: string
      type: string
      input?: unknown
      ctx?: {} | undefined
    }[]
  | undefined

export type ErrorResponse = components["schemas"]["ErrorResponse"]
export type HttpValidationResponse =
  components["schemas"]["HTTPValidationError"]

export type ErrorResponseUnion = ErrorResponse | HttpValidationResponse
