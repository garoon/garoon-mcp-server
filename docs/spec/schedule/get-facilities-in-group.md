# garoon-get-facilities-in-group

- Backlog ID: GTM-20013
- Garoon API: [`GET /api/v1/schedule/facilityGroups/{facilityGroupId}/facilities`](https://cybozu.dev/ja/garoon/docs/rest-api/schedule/get-facility-groups-facilities/)

## Summary

Get information of the facilities in a facility group via the LLM and the MCP server.

## Usage

Run the `garoon-get-facilities-in-group` tool from an MCP client such as Visual Studio Code or Cursor, or from MCP Inspector (Tools > `garoon-get-facilities-in-group`), to get the facilities in a facility group. See the [README](../../../README_en.md) for the setup.

## Input

| Property        | Required | Data type | Example | Description                                                                                                              |
| --------------- | -------- | --------- | ------- | ------------------------------------------------------------------------------------------------------------------------ |
| facilityGroupId | Yes      | `string`  | `"1"`   | Facility group ID to list facilities for (numeric string).                                                               |
| limit           | No       | `number`  | `10`    | Maximum number of facilities to return. Specify an integer between 1 and 1,000. If omitted, the default value is 100.    |
| offset          | No       | `number`  | `0`     | Number of facilities to skip from the beginning. Specify an integer of 0 or greater. If omitted, the default value is 0. |

## Output

| Property                   | Data type | Description                                                             |
| -------------------------- | --------- | ----------------------------------------------------------------------- |
| facilities                 | `array`   | List of facilities in the facility group.                               |
| facilities[].id            | `string`  | Facility ID (numeric string).                                           |
| facilities[].code          | `string`  | Facility code.                                                          |
| facilities[].name          | `string`  | Facility name.                                                          |
| facilities[].notes         | `string`  | Notes about the facility. Optional.                                     |
| facilities[].facilityGroup | `string`  | ID of the facility group that the facility belongs to (numeric string). |

The Garoon API does not return `hasNext` for this endpoint, so the output has no `hasNext` property. To find out whether more facilities exist, request the next page with `offset` until the result is empty.

## Example request

LLM prompt:

```text
Give me the information of facilities in group with facilityGroupId "1", limit 10, offset 0
```

Request input:

```json
{
  "facilityGroupId": "1",
  "limit": 10,
  "offset": 0
}
```

## Example response

LLM response:

```text
Here's the information for facilities in group:

Facilities Found
Facility1
- ID: 1
- Code: f1
The search returned 1 facility and there are no additional results available.
```

MCP server response:

```json
{
  "result": {
    "facilities": [
      {
        "id": "1",
        "name": "Facility1",
        "code": "f1",
        "notes": "memo",
        "facilityGroup": "1"
      }
    ]
  }
}
```

## Errors

Validation errors follow the errors of [`GET /api/v1/schedule/facilityGroups/{facilityGroupId}/facilities`](https://cybozu.dev/ja/garoon/docs/rest-api/schedule/get-facility-groups-facilities/).

See [Tool output](../error-output.md) for the format of an error.
