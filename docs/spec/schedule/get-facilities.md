# garoon-get-facilities

- Backlog ID: GTM-19614, GTM-19857
- Garoon API: [`GET /api/v1/schedule/facilities`](https://cybozu.dev/ja/garoon/docs/rest-api/schedule/get-facilities/)

## Summary

Get information of facilities via the LLM and the MCP server.

## Usage

Run the `garoon-get-facilities` tool from an MCP client such as Visual Studio Code or Cursor, or from MCP Inspector (Tools > `garoon-get-facilities`), to search for facilities. See the [README](../../../README_en.md) for the setup.

## Input

| Property | Required | Data type | Example   | Description                                                                                                              |
| -------- | -------- | --------- | --------- | ------------------------------------------------------------------------------------------------------------------------ |
| name     | Yes      | `string`  | `"fac_1"` | Name of the facilities to search for.                                                                                    |
| limit    | No       | `number`  | `10`      | Maximum number of facilities to return. Specify an integer between 1 and 1,000. If omitted, the default value is 100.    |
| offset   | No       | `number`  | `0`       | Number of facilities to skip from the beginning. Specify an integer of 0 or greater. If omitted, the default value is 0. |

## Output

| Property           | Data type | Description                                                                     |
| ------------------ | --------- | ------------------------------------------------------------------------------- |
| facilities         | `array`   | List of facilities that match the search.                                       |
| facilities[].id    | `string`  | Facility ID (numeric string).                                                   |
| facilities[].code  | `string`  | Facility code.                                                                  |
| facilities[].name  | `string`  | Facility name.                                                                  |
| facilities[].notes | `string`  | Notes about the facility. Optional.                                             |
| hasNext            | `boolean` | `true` if there are more facilities after the returned ones; otherwise `false`. |

## Example request

LLM prompt:

```text
Give me the information of fac_1 with limit 1, offset 0
```

Request input:

```json
{
  "name": "fac_1",
  "limit": 1,
  "offset": 0
}
```

## Example response

LLM response:

```text
Here's the information for facility "fac_1":
Facility Details:
ID: 2
Code: fac_1
Name: fac_1
Notes: Notes of fac_1
The search returned 1 result (as requested with limit=1 and offset=0), and there are no more facilities to retrieve (hasNext=false).
```

MCP server response:

```json
{
  "result": {
    "facilities": [
      {
        "id": "2",
        "code": "fac_1",
        "name": "fac_1",
        "notes": "Notes of fac_1"
      }
    ],
    "hasNext": false
  }
}
```

## Errors

Validation errors follow the errors of [`GET /api/v1/schedule/facilities`](https://cybozu.dev/ja/garoon/docs/rest-api/schedule/get-facilities/).

See [Tool output](../error-output.md) for the format of an error.
