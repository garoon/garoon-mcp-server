# garoon-get-bulletin-topic

- Backlog ID: GTM-21273
- Garoon API: [`GET /api/v1/bulletin/topics/{topicId}`](https://cybozu.dev/ja/garoon/docs/rest-api/bulletin/get-bulletin-topics/)

## Summary

Get full details of a specific bulletin board topic via the LLM and the MCP server.

## Usage

Run the `garoon-get-bulletin-topic` tool from an MCP client such as Visual Studio Code or Cursor, or from MCP Inspector (Tools > `garoon-get-bulletin-topic`), to get the full details of a bulletin board topic. See the [README](../../../README_en.md) for the setup.

## Input

| Property | Required | Data type | Example | Description                                   |
| -------- | -------- | --------- | ------- | --------------------------------------------- |
| topicId  | Yes      | `string`  | `"1"`   | Topic ID to get details for (numeric string). |

## Output

| Property                        | Data type | Description                                                                                                           |
| ------------------------------- | --------- | --------------------------------------------------------------------------------------------------------------------- |
| topic                           | `object`  | Full bulletin topic details.                                                                                          |
| topic.id                        | `string`  | Topic unique identifier (numeric string).                                                                             |
| topic.subject                   | `string`  | Topic title.                                                                                                          |
| topic.body                      | `string`  | Topic content text or HTML.                                                                                           |
| topic.isHtmlBody                | `boolean` | Whether the body content is in HTML format.                                                                           |
| topic.creator                   | `object`  | User who created the topic.                                                                                           |
| topic.creator.id                | `string`  | Creator's Garoon user ID.                                                                                             |
| topic.creator.code              | `string`  | Creator's login name.                                                                                                 |
| topic.creator.name              | `string`  | Creator's display name.                                                                                               |
| topic.updater                   | `object`  | User who last updated the topic.                                                                                      |
| topic.updater.id                | `string`  | Updater's Garoon user ID.                                                                                             |
| topic.updater.code              | `string`  | Updater's login name.                                                                                                 |
| topic.updater.name              | `string`  | Updater's display name.                                                                                               |
| topic.manuallySender            | `string`  | Manually entered sender name. Optional.                                                                               |
| topic.createdAt                 | `string`  | Date and time of creation in RFC 3339 format, in UTC (e.g. `2024-07-27T02:00:00Z`).                                   |
| topic.updatedAt                 | `string`  | Date and time of the last update in RFC 3339 format, in UTC (e.g. `2024-07-27T02:00:00Z`).                            |
| topic.acknowledgement           | `boolean` | Whether reading confirmation is enabled.                                                                              |
| topic.allowComments             | `boolean` | Whether comments are permitted.                                                                                       |
| topic.operatorType              | `string`  | Edit/delete permission type (`"ONLY_SENDER"` or `"SELECT_USERS"`).                                                    |
| topic.operators                 | `array`   | Users permitted to edit or delete the topic.                                                                          |
| topic.operators[].id            | `string`  | Permitted user's Garoon ID.                                                                                           |
| topic.operators[].code          | `string`  | Permitted user's login name.                                                                                          |
| topic.operators[].name          | `string`  | Permitted user's display name.                                                                                        |
| topic.attachments               | `array`   | List of attached files.                                                                                               |
| topic.attachments[].id          | `string`  | File identifier.                                                                                                      |
| topic.attachments[].name        | `string`  | File name.                                                                                                            |
| topic.attachments[].contentType | `string`  | MIME type of the file.                                                                                                |
| topic.attachments[].size        | `string`  | File size as a string.                                                                                                |
| topic.publicPeriod              | `object`  | Publication period details.                                                                                           |
| topic.publicPeriod.isUnlimited  | `boolean` | Whether the publication period is unlimited.                                                                          |
| topic.publicPeriod.start        | `string`  | Start of the publication period in RFC 3339 format, in UTC. Optional.                                                 |
| topic.publicPeriod.end          | `string`  | End of the publication period in RFC 3339 format, in UTC. Optional.                                                   |
| topic.isDraft                   | `boolean` | Whether this topic is a draft.                                                                                        |
| topic.isPublished               | `boolean` | Whether the publication has started.                                                                                  |
| topic.isExpired                 | `boolean` | Whether the publication period has ended.                                                                             |
| topic.category                  | `object`  | Category this topic belongs to.                                                                                       |
| topic.category.id               | `string`  | Category identifier (numeric string). Special categories use negative values: `-1` = pending approval, `-2` = drafts. |
| topic.category.name             | `string`  | Category name.                                                                                                        |

See [Date and time](../date-time.md) for the format of a date and time value.

## Example request

LLM prompt:

```text
Show me the details of bulletin topic 10
```

Request input:

```json
{
  "topicId": "10"
}
```

## Example response

LLM response:

```text
Here are the details of bulletin topic 10:

Title: Company Outing Announcement
Body: We are planning a company outing on August 15th.
      Please sign up by August 1st.

Details:
- Created by: Taro Yamada (2024-07-27T02:00:00Z)
- Updated by: Taro Yamada (2024-07-27T02:00:00Z)
- Category: General Announcements
- Comments allowed: Yes
- Reading confirmation: No
- Status: Published (not expired, not draft)
- Publication period: Unlimited
- Attachments: 1 file (outing_plan.pdf)
```

MCP server response:

```json
{
  "result": {
    "topic": {
      "id": "10",
      "subject": "Company Outing Announcement",
      "body": "We are planning a company outing on August 15th. Please sign up by August 1st.",
      "isHtmlBody": false,
      "creator": {
        "id": "100",
        "code": "taro_yamada",
        "name": "Taro Yamada"
      },
      "updater": {
        "id": "100",
        "code": "taro_yamada",
        "name": "Taro Yamada"
      },
      "createdAt": "2024-07-27T02:00:00Z",
      "updatedAt": "2024-07-27T02:00:00Z",
      "acknowledgement": false,
      "allowComments": true,
      "operatorType": "ONLY_SENDER",
      "operators": [],
      "attachments": [
        {
          "id": "500",
          "name": "outing_plan.pdf",
          "contentType": "application/pdf",
          "size": "2048"
        }
      ],
      "publicPeriod": {
        "isUnlimited": true
      },
      "isDraft": false,
      "isPublished": true,
      "isExpired": false,
      "category": {
        "id": "1",
        "name": "General Announcements"
      }
    }
  }
}
```

## Errors

Validation errors follow the errors of [`GET /api/v1/bulletin/topics/{topicId}`](https://cybozu.dev/ja/garoon/docs/rest-api/bulletin/get-bulletin-topics/).

See [Tool output](../error-output.md) for the format of an error.
