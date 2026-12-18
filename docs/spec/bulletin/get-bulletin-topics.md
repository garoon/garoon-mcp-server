# garoon-get-bulletin-topics

- Backlog ID: GTM-21273
- Garoon API: [`GET /api/v1/bulletin/categories/{categoryId}`](https://cybozu.dev/ja/garoon/docs/rest-api/bulletin/get-bulletin-categories-list/)

## Summary

Get bulletin board topics in a specific category via the LLM and the MCP server.

## Usage

Run the `garoon-get-bulletin-topics` tool from an MCP client such as Visual Studio Code or Cursor, or from MCP Inspector (Tools > `garoon-get-bulletin-topics`), to get bulletin board topics in a category. See the [README](../../../README_en.md) for the setup.

## Input

| Property   | Required | Data type | Example | Description                                                                                                          |
| ---------- | -------- | --------- | ------- | -------------------------------------------------------------------------------------------------------------------- |
| categoryId | Yes      | `string`  | `"1"`   | Category ID to get topics from (numeric string).                                                                     |
| limit      | No       | `number`  | `10`    | Maximum number of topics to return. Specify an integer between 1 and 1,000. If omitted, the default value is 100.    |
| offset     | No       | `number`  | `0`     | Number of topics to skip from the beginning. Specify an integer of 0 or greater. If omitted, the default value is 0. |

## Output

| Property                | Data type | Description                                                                                                                                     |
| ----------------------- | --------- | ----------------------------------------------------------------------------------------------------------------------------------------------- |
| hasNext                 | `boolean` | `true` if there are more topics after the returned ones; otherwise `false`.                                                                     |
| topics                  | `array`   | List of bulletin topics in the category.                                                                                                        |
| topics[].id             | `string`  | Topic unique identifier (numeric string).                                                                                                       |
| topics[].subject        | `string`  | Topic title.                                                                                                                                    |
| topics[].updatedAt      | `string`  | Date and time of the last update in RFC 3339 format, with the offset of the time zone of the executing user (e.g. `2024-07-27T11:00:00+09:00`). |
| topics[].updater        | `object`  | User who last updated the topic.                                                                                                                |
| topics[].updater.id     | `string`  | Updater's Garoon user ID.                                                                                                                       |
| topics[].updater.code   | `string`  | Updater's login name.                                                                                                                           |
| topics[].updater.name   | `string`  | Updater's display name.                                                                                                                         |
| topics[].manuallySender | `string`  | Manually entered sender name. Optional.                                                                                                         |

See [Date and time](../date-time.md) for the format of a date and time value.

## Example request

LLM prompt:

```text
Show me the bulletin topics in category 1 with limit 3
```

Request input:

```json
{
  "categoryId": "1",
  "limit": 3
}
```

## Example response

LLM response:

```text
Here are the bulletin topics in category 1:

Topics Found:
1. Company Outing Announcement
   - ID: 10
   - Updated: 2024-07-27T11:00:00+09:00
   - Updated by: Taro Yamada

2. Office Relocation Notice
   - ID: 11
   - Updated: 2024-07-28T09:00:00+09:00
   - Updated by: Jiro Suzuki

The search returned 2 topics and there are no additional results
available (hasNext: false).
```

MCP server response:

```json
{
  "result": {
    "topics": [
      {
        "id": "10",
        "subject": "Company Outing Announcement",
        "updatedAt": "2024-07-27T11:00:00+09:00",
        "updater": {
          "id": "100",
          "code": "taro_yamada",
          "name": "Taro Yamada"
        }
      },
      {
        "id": "11",
        "subject": "Office Relocation Notice",
        "updatedAt": "2024-07-28T09:00:00+09:00",
        "updater": {
          "id": "200",
          "code": "jiro_suzuki",
          "name": "Jiro Suzuki"
        },
        "manuallySender": "Admin"
      }
    ],
    "hasNext": false
  }
}
```

## Errors

Validation errors follow the errors of [`GET /api/v1/bulletin/categories/{categoryId}`](https://cybozu.dev/ja/garoon/docs/rest-api/bulletin/get-bulletin-categories-list/).

See [Tool output](../error-output.md) for the format of an error.
