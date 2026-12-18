# Tool output

## Summary

Every tool returns its output in the same structure. `src/core/register.ts` wraps the handler of each tool, validates a successful result against the output schema of the tool, and converts an error into an error output with `src/core/error-handler.ts`.

## Successful output

A successful output has the result of the tool in the `result` property. The same object is returned as `structuredContent` and as JSON text in `content`.

```json
{
  "result": {
    "users": [
      {
        "id": "2",
        "code": "user1",
        "name": "user1"
      }
    ],
    "hasNext": false
  }
}
```

The result is validated against the output schema of the tool before it is returned. A property that the output schema does not define is removed.

## Error output

An error output has `isError: true` in the tool result and has no `result` property. The same object is returned as `structuredContent` and as JSON text in `content`.

| Property     | Data type | Description                                                                                                                                                                                 |
| ------------ | --------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| error        | `string`  | Error message. Always present.                                                                                                                                                              |
| status       | `number`  | HTTP status code from the Garoon API. Present only when the error is an HTTP error response.                                                                                                |
| responseText | `string`  | Response body from the Garoon API. Present only when the error is an HTTP error response. A body longer than 2,000 characters is cut at 2,000 characters and `... (truncated)` is appended. |

The `error` property depends on the cause.

| Cause                                                                                                                         | `error`                                    |
| ----------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------ |
| The Garoon API returned an HTTP error response.                                                                               | `HTTP Error <status>`                      |
| A schema validation failed inside the tool, for example when the response of the Garoon API does not match the output schema. | `Validation error: <path>: <message>, ...` |
| Another error was thrown, for example by Public Only Mode.                                                                    | The message of the error                   |
| A value that is not an error was thrown.                                                                                      | `Unknown error occurred`                   |

## Example error output

```json
{
  "error": "HTTP Error 404",
  "status": 404,
  "responseText": "<response body from the Garoon API>"
}
```
