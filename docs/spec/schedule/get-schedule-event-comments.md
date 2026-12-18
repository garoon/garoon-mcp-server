# garoon-get-schedule-event-comments

- Backlog ID: GTM-21607
- Garoon API: [`GET /api/v1/schedule/events/{eventId}/comments`](https://cybozu.dev/ja/garoon/docs/rest-api/schedule/get-schedule-comments/)

## Summary

Get the list of comments on a schedule event via the LLM and the MCP server.

## Usage

Run the `garoon-get-schedule-event-comments` tool from an MCP client such as Visual Studio Code or Cursor, or from MCP Inspector (Tools > `garoon-get-schedule-event-comments`), to get the list of comments on a schedule event. See the [README](../../../README_en.md) for the setup.

## Input

| Property | Required | Data type | Example | Description                                                                                                            |
| -------- | -------- | --------- | ------- | ---------------------------------------------------------------------------------------------------------------------- |
| eventId  | Yes      | `string`  | `"5"`   | Schedule event ID to list comments for (numeric string).                                                               |
| limit    | No       | `number`  | `10`    | Maximum number of comments to return. Specify an integer between 1 and 1,000. If omitted, the default value is 100.    |
| offset   | No       | `number`  | `0`     | Number of comments to skip from the beginning. Specify an integer of 0 or greater. If omitted, the default value is 0. |

## Output

| Property                   | Data type | Description                                                                                                             |
| -------------------------- | --------- | ----------------------------------------------------------------------------------------------------------------------- |
| comments                   | `array`   | List of comments, sorted by `createdAt` in descending order (newest first). Empty array when the event has no comments. |
| comments[].id              | `string`  | ID of the comment (numeric string).                                                                                     |
| comments[].body            | `string`  | Raw comment body as entered by the user, returned without HTML escaping.                                                |
| comments[].createdAt       | `string`  | Date and time of creation in RFC 3339 format, in UTC (e.g. `2026-07-13T03:25:18Z`).                                     |
| comments[].creator         | `object`  | User who created the comment.                                                                                           |
| comments[].creator.id      | `string`  | Creator's Garoon user ID. Empty string if the user has been deleted.                                                    |
| comments[].creator.code    | `string`  | Creator's login name.                                                                                                   |
| comments[].creator.name    | `string`  | Creator's display name.                                                                                                 |
| comments[].mentions        | `array`   | Users, organizations, or roles mentioned in the comment. Empty array when there are no mentions.                        |
| comments[].mentions[].type | `string`  | Type of the mentioned entity: `USER`, `ORGANIZATION`, `ROLE`, or `ATTENDEES`.                                           |
| comments[].mentions[].id   | `string`  | ID of the mentioned entity. Empty string if the entity has been deleted, or `"attendees"` when `type` is `ATTENDEES`.   |
| comments[].mentions[].code | `string`  | Code of the mentioned entity. Empty string if the entity has been deleted, or when `type` is `ATTENDEES`.               |
| comments[].mentions[].name | `string`  | Display name of the mentioned entity. `"Attendees"` when `type` is `ATTENDEES`.                                         |
| hasNext                    | `boolean` | `true` if there are more comments after the returned ones; otherwise `false`.                                           |

See [Date and time](../date-time.md) for the format of a date and time value.

## Example request

LLM prompt:

```text
get the comments of event 5
```

Request input:

```json
{
  "eventId": "5"
}
```

LLM prompt with pagination:

```text
get the first comment of event 5
```

Request input:

```json
{
  "eventId": "5",
  "limit": 1
}
```

## Example response

LLM response:

```text
Here are the comments on event 5:

1. Administrator — 2026-07-13 03:25
   "test mention u1"
   Mentions: @user1
```

MCP server response:

```json
{
  "result": {
    "comments": [
      {
        "id": "4",
        "body": "test mention u1",
        "createdAt": "2026-07-13T03:25:18Z",
        "creator": {
          "id": "1",
          "code": "Administrator",
          "name": "Administrator"
        },
        "mentions": [
          {
            "type": "USER",
            "id": "2",
            "code": "user1",
            "name": "user1"
          }
        ]
      }
    ],
    "hasNext": false
  }
}
```

## Public Only Mode

The response of the comment API does not include the visibility type of the event. When Public Only Mode (`GAROON_PUBLIC_ONLY`) is enabled, the tool therefore gets the event with `GET /api/v1/schedule/events/{eventId}` first. If the `visibilityType` of the event is not `PUBLIC`, the tool does not get the comments and fails with the following error. See [Configuration](../configuration.md) for the mode.

```text
Comments of a private event cannot be retrieved because Public Only Mode (GAROON_PUBLIC_ONLY) is enabled
```

## Errors

Validation errors follow the errors of [`GET /api/v1/schedule/events/{eventId}/comments`](https://cybozu.dev/ja/garoon/docs/rest-api/schedule/get-schedule-comments/).

See [Tool output](../error-output.md) for the format of an error.
