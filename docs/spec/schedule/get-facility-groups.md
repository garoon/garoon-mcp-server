# garoon-get-facility-groups

- Backlog ID: GTM-20013
- Garoon API: [`GET /api/v1/schedule/facilityGroups`](https://cybozu.dev/ja/garoon/docs/rest-api/schedule/get-facility-groups/)

## Summary

Get information of facility groups via the LLM and the MCP server.

## Usage

Run the `garoon-get-facility-groups` tool from an MCP client such as Visual Studio Code or Cursor, or from MCP Inspector (Tools > `garoon-get-facility-groups`), to get a list of facility groups. See the [README](../../../README_en.md) for the setup.

## Input

| Property | Required | Data type | Example | Description                                                                                                                   |
| -------- | -------- | --------- | ------- | ----------------------------------------------------------------------------------------------------------------------------- |
| limit    | No       | `number`  | `10`    | Maximum number of facility groups to return. Specify an integer between 1 and 1,000. If omitted, the default value is 100.    |
| offset   | No       | `number`  | `0`     | Number of facility groups to skip from the beginning. Specify an integer of 0 or greater. If omitted, the default value is 0. |

## Output

| Property                                  | Data type          | Description                                                                                 |
| ----------------------------------------- | ------------------ | ------------------------------------------------------------------------------------------- |
| facilityGroups                            | `array`            | List of facility groups.                                                                    |
| facilityGroups[].id                       | `string`           | Facility group ID (numeric string).                                                         |
| facilityGroups[].name                     | `string`           | Facility group name.                                                                        |
| facilityGroups[].code                     | `string`           | Facility group code.                                                                        |
| facilityGroups[].notes                    | `string` \| `null` | Notes about the facility group. Optional.                                                   |
| facilityGroups[].parentFacilityGroup      | `string` \| `null` | ID of the parent facility group (numeric string). `null` when there is no parent. Optional. |
| facilityGroups[].childFacilityGroups      | `array` \| `null`  | Child facility groups. Optional.                                                            |
| facilityGroups[].childFacilityGroups[].id | `string`           | ID of the child facility group (numeric string).                                            |
| hasNext                                   | `boolean`          | `true` if there are more facility groups after the returned ones; otherwise `false`.        |

## Example request

LLM prompt:

```text
Give me the information of facility groups with limit 10, offset 0
```

Request input:

```json
{
  "limit": 10,
  "offset": 0
}
```

## Example response

LLM response:

```text
Here's the information for facility groups:

Facility groups Found
FacilityGroup1
- ID: 1
- Code: g1
FacilityGroup2
- ID: 2
- Code: g2
The search returned 2 facility groups and there are no additional results available (hasNext: false).
```

MCP server response:

```json
{
  "result": {
    "facilityGroups": [
      {
        "id": "1",
        "name": "FacilityGroup1",
        "code": "g1",
        "notes": "memo",
        "parentFacilityGroup": null,
        "childFacilityGroups": [{ "id": "2" }]
      },
      {
        "id": "2",
        "name": "FacilityGroup2",
        "code": "g2",
        "notes": "",
        "parentFacilityGroup": "1",
        "childFacilityGroups": []
      }
    ],
    "hasNext": false
  }
}
```

## Errors

Validation errors follow the errors of [`GET /api/v1/schedule/facilityGroups`](https://cybozu.dev/ja/garoon/docs/rest-api/schedule/get-facility-groups/).

See [Tool output](../error-output.md) for the format of an error.
