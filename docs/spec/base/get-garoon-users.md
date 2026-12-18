# garoon-get-users

- Backlog ID: GTM-19689, GTM-19857
- Garoon API: [`GET /api/v1/base/users`](https://cybozu.dev/ja/garoon/docs/rest-api/base/get-users/)

## Summary

Get user information via the LLM and the MCP server.

## Usage

Run the `garoon-get-users` tool from an MCP client such as Visual Studio Code or Cursor, or from MCP Inspector (Tools > `garoon-get-users`), to get a list of users. See the [README](../../../README_en.md) for the setup.

## Input

| Property | Required | Data type | Example   | Description                                                                                                                                                                                                                                                                                                                                                                                                                                                    |
| -------- | -------- | --------- | --------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| name     | No       | `string`  | `"user1"` | The name to search for. The Garoon API matches it partially against the display name and the login name of a user. It also searches the localized name (cloud version) or the English name (packaged version). When `name` is not specified or is an empty string, the tool searches with the login name of the executing user (`GAROON_USERNAME`) instead. This search can also return other users whose display name or login name contains that login name. |
| limit    | No       | `number`  | `10`      | Maximum number of users to return. Specify an integer between 1 and 1,000. If omitted, the default value is 100.                                                                                                                                                                                                                                                                                                                                               |
| offset   | No       | `number`  | `0`       | Number of users to skip from the beginning. Specify an integer of 0 or greater. If omitted, the default value is 0.                                                                                                                                                                                                                                                                                                                                            |

## Output

| Property     | Data type | Description                                                                |
| ------------ | --------- | -------------------------------------------------------------------------- |
| users        | `array`   | List of users that match the search.                                       |
| users[].id   | `string`  | ID of the user (numeric string).                                           |
| users[].code | `string`  | Login name of the user.                                                    |
| users[].name | `string`  | Display name of the user.                                                  |
| hasNext      | `boolean` | `true` if there are more users after the returned ones; otherwise `false`. |

## Example request

LLM prompt with a user name:

```text
get user1
```

Request input:

```json
{
  "name": "user1"
}
```

LLM prompt without a user name:

```text
give me my information
```

Request input:

```json
{}
```

## Example response

LLM response with a user name:

```text
Great! I found the user "user1". Here are the search results:

User Found:

ID: 2
Code: user1
Name: user1
```

MCP server response:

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

LLM response without a user name:

```text
Here is your information from Garoon:
Your Profile:
Name: Administrator
User ID: 1
User Code: Administrator
This appears to be the Administrator account you're currently logged in with.
```

MCP server response:

```json
{
  "result": {
    "users": [
      {
        "id": "1",
        "code": "Administrator",
        "name": "Administrator"
      }
    ],
    "hasNext": false
  }
}
```

## Errors

Validation errors follow the errors of [`GET /api/v1/base/users`](https://cybozu.dev/ja/garoon/docs/rest-api/base/get-users/).

See [Tool output](../error-output.md) for the format of an error.
