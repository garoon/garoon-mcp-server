# garoon-create-schedule-event

- Backlog ID: GTM-19520
- Garoon API: [`POST /api/v1/schedule/events`](https://cybozu.dev/ja/garoon/docs/rest-api/schedule/add-schedule-event/)

## Summary

Create a schedule event via the LLM and the MCP server.

## Usage

Run the `garoon-create-schedule-event` tool from an MCP client such as Visual Studio Code or Cursor, or from MCP Inspector (Tools > `garoon-create-schedule-event`), to create a new schedule event. See the [README](../../../README_en.md) for the setup.

## Input

| Property             | Required | Data type | Example                                                                 | Description                                                                                                                                                                                                                         |
| -------------------- | -------- | --------- | ----------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| eventType            | No       | `string`  | `"REGULAR"`                                                             | Event type. Specify `REGULAR` (regular event) or `ALL_DAY` (all-day event). The default value is `REGULAR`.                                                                                                                         |
| eventMenu            | No       | `string`  | `"event menu"`                                                          | Event menu. If omitted, the server does not send it and the default of the Garoon API applies.                                                                                                                                      |
| subject              | No       | `string`  | `"New Schedule"`                                                        | Event title. The default value is `"New Schedule"`.                                                                                                                                                                                 |
| notes                | No       | `string`  | `"notes"`                                                               | Notes of the event.                                                                                                                                                                                                                 |
| visibilityType       | No       | `string`  | `"PRIVATE"`                                                             | Visibility type. Specify `PUBLIC` or `PRIVATE`. The default value is `PUBLIC`.                                                                                                                                                      |
| start                | Yes      | `object`  | `{ "dateTime": "2025-08-29T12:00:00+09:00", "timeZone": "Asia/Tokyo" }` | Start of the event.                                                                                                                                                                                                                 |
| start.dateTime       | Yes      | `string`  | `"2025-08-29T12:00:00+09:00"`                                           | Start date and time in RFC 3339 format.                                                                                                                                                                                             |
| start.timeZone       | Yes      | `string`  | `"Asia/Tokyo"`                                                          | Time zone of the start date and time.                                                                                                                                                                                               |
| end                  | No       | `object`  | `{ "dateTime": "2025-08-29T13:00:00+09:00", "timeZone": "Asia/Tokyo" }` | End of the event. Required if any of the following is true: `facilities` is specified, `eventType` is `ALL_DAY`, or `isStartOnly` is `false`.                                                                                       |
| end.dateTime         | Yes      | `string`  | `"2025-08-29T13:00:00+09:00"`                                           | End date and time in RFC 3339 format.                                                                                                                                                                                               |
| end.timeZone         | Yes      | `string`  | `"Asia/Tokyo"`                                                          | Time zone of the end date and time.                                                                                                                                                                                                 |
| isAllDay             | No       | `boolean` | `true`                                                                  | Whether the event lasts all day. The default value is `false`.                                                                                                                                                                      |
| isStartOnly          | No       | `boolean` | `true`                                                                  | Must be `true` if `end` is not specified. The default value is `false`.                                                                                                                                                             |
| attendees            | No       | `array`   | `[{ "type": "USER", "id": "1" }]`                                       | List of attendees. Required if `facilities` is not specified.                                                                                                                                                                       |
| attendees[].type     | Yes      | `string`  | `"USER"`                                                                | Attendee type. Specify `ORGANIZATION` or `USER`.                                                                                                                                                                                    |
| attendees[].id       | No       | `string`  | `"1"`                                                                   | Organization ID for `ORGANIZATION`, or Garoon user ID for `USER`. Required if `attendees[].code` is not specified.                                                                                                                  |
| attendees[].code     | No       | `string`  | `"cybozu"`                                                              | Organization code for `ORGANIZATION`, or Garoon user name (login name) for `USER`. For the packaged version of Garoon, the login name must be set to be public. Required if `attendees[].id` is not specified.                      |
| watchers             | No       | `array`   | `[{ "type": "USER", "id": "1" }]`                                       | Users, organizations, or roles that the event is shared with.                                                                                                                                                                       |
| watchers[].type      | Yes      | `string`  | `"USER"`                                                                | Watcher type. Specify `ORGANIZATION`, `USER`, or `ROLE`.                                                                                                                                                                            |
| watchers[].id        | No       | `string`  | `"1"`                                                                   | Organization ID for `ORGANIZATION`, Garoon user ID for `USER`, or role ID for `ROLE`. Required if `watchers[].code` is not specified.                                                                                               |
| watchers[].code      | No       | `string`  | `"c000001"`                                                             | Organization code for `ORGANIZATION`, Garoon user name (login name) for `USER`, or role name for `ROLE`. For the packaged version of Garoon, the login name must be set to be public. Required if `watchers[].id` is not specified. |
| facilities           | No       | `array`   | `[{ "code": "F001" }]`                                                  | Facilities of the event. Required if `attendees` is not specified.                                                                                                                                                                  |
| facilities[].id      | No       | `string`  | `"1"`                                                                   | Facility ID. Required if `facilities[].code` is not specified.                                                                                                                                                                      |
| facilities[].code    | No       | `string`  | `"F001"`                                                                | Facility code. Required if `facilities[].id` is not specified.                                                                                                                                                                      |
| facilityUsingPurpose | No       | `string`  | `"Because of the explanation of a new plan."`                           | Purpose of the facility use. Required if a specified facility has the facility usage request enabled.                                                                                                                               |

In an `end` object that is specified, `dateTime` and `timeZone` are both required.

When both `id` and `code` are specified for an attendee, a watcher, or a facility, only `id` is sent to the Garoon API.

See [Date and time](../date-time.md) for the format of a date and time value.

## Output

| Property                               | Data type | Description                                                                                                                        |
| -------------------------------------- | --------- | ---------------------------------------------------------------------------------------------------------------------------------- |
| id                                     | `string`  | Event ID (numeric string).                                                                                                         |
| eventType                              | `string`  | Event type: `REGULAR` or `ALL_DAY`.                                                                                                |
| eventMenu                              | `string`  | Event menu. Optional.                                                                                                              |
| subject                                | `string`  | Event title.                                                                                                                       |
| notes                                  | `string`  | Notes of the event. Optional.                                                                                                      |
| visibilityType                         | `string`  | Visibility type: `PUBLIC` or `PRIVATE`. Optional.                                                                                  |
| isStartOnly                            | `boolean` | Whether the event has only a start date and time.                                                                                  |
| isAllDay                               | `boolean` | Whether the event lasts all day.                                                                                                   |
| start                                  | `object`  | Start of the event.                                                                                                                |
| start.dateTime                         | `string`  | Start date and time in RFC 3339 format, with the offset of the time zone of the executing user (e.g. `2025-08-29T12:00:00+09:00`). |
| start.timeZone                         | `string`  | Time zone of the start date and time (e.g. `Asia/Tokyo`).                                                                          |
| end                                    | `object`  | End of the event. Optional.                                                                                                        |
| end.dateTime                           | `string`  | End date and time in RFC 3339 format, with the offset of the time zone of the executing user (e.g. `2025-08-29T12:00:00+09:00`).   |
| end.timeZone                           | `string`  | Time zone of the end date and time (e.g. `Asia/Tokyo`).                                                                            |
| attendees                              | `array`   | Attendees of the event.                                                                                                            |
| attendees[].id                         | `string`  | ID of the attendee (numeric string).                                                                                               |
| attendees[].code                       | `string`  | Login name of the user, or code of the organization.                                                                               |
| attendees[].name                       | `string`  | Display name of the attendee.                                                                                                      |
| attendees[].type                       | `string`  | Attendee type (e.g. `USER`, `ORGANIZATION`).                                                                                       |
| attendees[].attendanceResponse         | `object`  | Attendance response of the attendee. Optional.                                                                                     |
| attendees[].attendanceResponse.status  | `string`  | Attendance status (e.g. `PENDING`).                                                                                                |
| attendees[].attendanceResponse.comment | `string`  | Comment of the attendee on the attendance. Optional.                                                                               |
| facilities                             | `array`   | Facilities of the event. Optional.                                                                                                 |
| facilities[].id                        | `string`  | Facility ID (numeric string).                                                                                                      |
| facilities[].code                      | `string`  | Facility code.                                                                                                                     |
| facilities[].name                      | `string`  | Facility name.                                                                                                                     |
| facilities[].notes                     | `string`  | Notes about the facility. Optional.                                                                                                |
| facilityUsingPurpose                   | `string`  | Purpose of the facility use. Optional.                                                                                             |
| watchers                               | `array`   | Users, organizations, or roles that the event is shared with. Optional.                                                            |
| watchers[].type                        | `string`  | Watcher type: `ORGANIZATION`, `USER`, or `ROLE`.                                                                                   |
| watchers[].id                          | `string`  | ID of the watcher (numeric string).                                                                                                |
| watchers[].code                        | `string`  | Code of the watcher.                                                                                                               |
| watchers[].name                        | `string`  | Name of the watcher.                                                                                                               |

See [Date and time](../date-time.md) for the format of a date and time value.

## Example request

LLM prompt:

```text
Please help me create an event for tomorrow, including cybozu as attendee, from 10-11am, share with Administrator users, subject test MCP
```

Request input:

```json
{
  "attendees": [
    {
      "id": "2",
      "type": "USER"
    }
  ],
  "end": {
    "dateTime": "2025-08-29T13:00:00+09:00",
    "timeZone": "Asia/Tokyo"
  },
  "eventType": "REGULAR",
  "start": {
    "dateTime": "2025-08-29T12:00:00+09:00",
    "timeZone": "Asia/Tokyo"
  },
  "subject": "test MCP",
  "visibilityType": "PUBLIC",
  "watchers": [
    {
      "id": "1",
      "type": "USER"
    }
  ]
}
```

## Example response

LLM response:

```text
Great! I've successfully created the schedule event with the following details:

Event ID: 11
Date: Tomorrow (August 29, 2025)
Time: 12:00-13:00 PM (JST)
Subject: test MCP
Attendee: cybozu (User ID: 2)
Shared with: Administrator (User ID: 1) as a watcher
Visibility: Public

The event has been created successfully in Garoon!
```

MCP server response:

```json
{
  "result": {
    "id": "11",
    "eventType": "REGULAR",
    "eventMenu": "",
    "subject": "test MCP",
    "notes": "",
    "visibilityType": "PUBLIC",
    "isStartOnly": false,
    "isAllDay": false,
    "start": {
      "dateTime": "2025-08-29T12:00:00+09:00",
      "timeZone": "Asia/Tokyo"
    },
    "end": {
      "dateTime": "2025-08-29T13:00:00+09:00",
      "timeZone": "Asia/Tokyo"
    },
    "attendees": [
      {
        "id": "2",
        "code": "cybozu",
        "name": "cybozu",
        "type": "USER"
      }
    ],
    "facilities": [],
    "watchers": [
      {
        "type": "USER",
        "id": "1",
        "code": "Administrator",
        "name": "Administrator"
      }
    ]
  }
}
```

## Errors

| Cause                                                                    | Error message                              |
| ------------------------------------------------------------------------ | ------------------------------------------ |
| An attendee object is provided but neither `id` nor `code` is specified. | Either id or code is required for attendee |
| A watcher object is provided but neither `id` nor `code` is specified.   | Either id or code is required for watcher  |
| A facility object is provided but neither `id` nor `code` is specified.  | Either id or code is required for facility |

Other validation errors follow the errors of [`POST /api/v1/schedule/events`](https://cybozu.dev/ja/garoon/docs/rest-api/schedule/add-schedule-event/).

See [Tool output](../error-output.md) for the format of an error.
