# garoon-get-bulletin-categories

- Backlog ID: GTM-21273
- Garoon API: [`GET /api/v1/bulletin/categories`](https://cybozu.dev/ja/garoon/docs/rest-api/bulletin/get-bulletin-categories/)

## Summary

Get bulletin board categories via the LLM and the MCP server.

## Usage

Run the `garoon-get-bulletin-categories` tool from an MCP client such as Visual Studio Code or Cursor, or from MCP Inspector (Tools > `garoon-get-bulletin-categories`), to get bulletin board categories. See the [README](../../../README_en.md) for the setup.

## Input

| Property | Required | Data type | Example | Description                                                                                                              |
| -------- | -------- | --------- | ------- | ------------------------------------------------------------------------------------------------------------------------ |
| parentId | No       | `number`  | `1`     | Parent category ID. Special values: `1` = root (default), `-1` = pending approval, `-2` = drafts.                        |
| limit    | No       | `number`  | `10`    | Maximum number of categories to return. Specify an integer between 1 and 1,000. If omitted, the default value is 100.    |
| offset   | No       | `number`  | `0`     | Number of categories to skip from the beginning. Specify an integer of 0 or greater. If omitted, the default value is 0. |

## Output

| Property                      | Data type          | Description                                                                                                                  |
| ----------------------------- | ------------------ | ---------------------------------------------------------------------------------------------------------------------------- |
| hasNext                       | `boolean`          | `true` if there are more categories after the returned ones; otherwise `false`.                                              |
| categories                    | `array`            | List of bulletin board categories.                                                                                           |
| categories[].id               | `string`           | Category unique identifier (numeric string). Special categories use negative values: `-1` = pending approval, `-2` = drafts. |
| categories[].name             | `string`           | Category name.                                                                                                               |
| categories[].description      | `string` \| `null` | Category memo (`null` if none exists).                                                                                       |
| categories[].hasSubCategories | `boolean`          | Whether this category has child categories.                                                                                  |

## Example request

LLM prompt:

```text
Give me the bulletin board categories with limit 5
```

Request input:

```json
{
  "limit": 5
}
```

## Example response

LLM response:

```text
Here are the bulletin board categories:

Categories Found:
1. General Announcements
   - ID: 1
   - Description: Company-wide announcements
   - Has Sub-categories: true

2. HR Department
   - ID: 2
   - Description: null
   - Has Sub-categories: false

The search returned 2 categories and there are no additional results
available (hasNext: false).
```

MCP server response:

```json
{
  "result": {
    "categories": [
      {
        "id": "1",
        "name": "General Announcements",
        "description": "Company-wide announcements",
        "hasSubCategories": true
      },
      {
        "id": "2",
        "name": "HR Department",
        "description": null,
        "hasSubCategories": false
      }
    ],
    "hasNext": false
  }
}
```

## Errors

Validation errors follow the errors of [`GET /api/v1/bulletin/categories`](https://cybozu.dev/ja/garoon/docs/rest-api/bulletin/get-bulletin-categories/).

See [Tool output](../error-output.md) for the format of an error.
