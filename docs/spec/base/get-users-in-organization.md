# garoon-get-users-in-organization

- Backlog ID: GTM-19613
- Garoon API: [`GET /api/v1/base/organizations/{organizationId}/users`](https://cybozu.dev/ja/garoon/docs/rest-api/base/get-organization-users/)

## Summary

Get the users of an organization via the LLM and the MCP server.

## Usage

Run the `garoon-get-users-in-organization` tool from an MCP client such as Visual Studio Code or Cursor, or from MCP Inspector (Tools > `garoon-get-users-in-organization`), to get the users of an organization. See the [README](../../../README_en.md) for the setup.

## Input

| Property       | Required | Data type | Example | Description                                                                                                         |
| -------------- | -------- | --------- | ------- | ------------------------------------------------------------------------------------------------------------------- |
| organizationId | Yes      | `string`  | `"1"`   | The ID of the organization that the users belong to.                                                                |
| limit          | No       | `number`  | `10`    | Maximum number of users to return. Specify an integer between 1 and 1,000. If omitted, the default value is 100.    |
| offset         | No       | `number`  | `0`     | Number of users to skip from the beginning. Specify an integer of 0 or greater. If omitted, the default value is 0. |

## Output

| Property     | Data type | Description                                                                |
| ------------ | --------- | -------------------------------------------------------------------------- |
| users        | `array`   | List of users in the organization.                                         |
| users[].id   | `string`  | ID of the user (numeric string).                                           |
| users[].code | `string`  | Login name of the user.                                                    |
| users[].name | `string`  | Display name of the user.                                                  |
| hasNext      | `boolean` | `true` if there are more users after the returned ones; otherwise `false`. |

## Example request

LLM prompt:

```text
Find users belonging to organization ID "1" with limit 10, offset 0
```

Request input:

```json
{
  "organizationId": "1",
  "limit": 10,
  "offset": 0
}
```

## Example response

LLM response:

```text
Found 1 user belonging to organization ID "1":

Users Found
u1
- ID: 2
- Code: u1
- Name: u1
No additional results are available (hasNext: false).
```

MCP server response:

```json
{
  "result": {
    "users": [
      {
        "id": "2",
        "code": "u1",
        "name": "u1"
      }
    ],
    "hasNext": false
  }
}
```

## Errors

Validation errors follow the errors of [`GET /api/v1/base/organizations/{organizationId}/users`](https://cybozu.dev/ja/garoon/docs/rest-api/base/get-organization-users/).

See [Tool output](../error-output.md) for the format of an error.
