# garoon-get-organizations

- Backlog ID: GTM-19609, GTM-19857
- Garoon API: [`GET /api/v1/base/organizations`](https://cybozu.dev/ja/garoon/docs/rest-api/base/get-organizations/)

## Summary

Get a list of organizations via the LLM and the MCP server.

## Usage

Run the `garoon-get-organizations` tool from an MCP client such as Visual Studio Code or Cursor, or from MCP Inspector (Tools > `garoon-get-organizations`), to get a list of organizations. See the [README](../../../README_en.md) for the setup.

## Input

| Property | Required | Data type | Example  | Description                                                                                                                 |
| -------- | -------- | --------- | -------- | --------------------------------------------------------------------------------------------------------------------------- |
| name     | Yes      | `string`  | `"Org1"` | The name of the organization to search for.                                                                                 |
| limit    | No       | `number`  | `10`     | Maximum number of organizations to return. Specify an integer between 1 and 1,000. If omitted, the default value is 100.    |
| offset   | No       | `number`  | `0`      | Number of organizations to skip from the beginning. Specify an integer of 0 or greater. If omitted, the default value is 0. |

## Output

| Property             | Data type | Description                                                                         |
| -------------------- | --------- | ----------------------------------------------------------------------------------- |
| organizations        | `array`   | List of organizations that match the search, in ascending order of organization ID. |
| organizations[].id   | `string`  | Organization ID (numeric string).                                                   |
| organizations[].code | `string`  | Organization code.                                                                  |
| organizations[].name | `string`  | Organization name.                                                                  |
| hasNext              | `boolean` | `true` if there are more organizations after the returned ones; otherwise `false`.  |

## Example request

LLM prompt:

```text
Find organizations with name "Org" limit 10
```

Request input:

```json
{
  "name": "Org",
  "limit": 10
}
```

## Example response

LLM response:

```text
Here are the organizations found with "Org" in their name:

Organizations Found
Org1
- ID: 1
- Code: Org1
Org2
- ID: 2
- Code: Org2
The search returned 2 organizations and there are no additional results available (hasNext: false), so these are all the organizations in the system that match "Org" in their name.
```

MCP server response:

```json
{
  "result": {
    "organizations": [
      {
        "id": "1",
        "code": "Org1",
        "name": "Org1"
      },
      {
        "id": "2",
        "code": "Org2",
        "name": "Org2"
      }
    ],
    "hasNext": false
  }
}
```

## Errors

Validation errors follow the errors of [`GET /api/v1/base/organizations`](https://cybozu.dev/ja/garoon/docs/rest-api/base/get-organizations/).

See [Tool output](../error-output.md) for the format of an error.
