# garoon-get-schedule-events

- Backlog ID: GTM-19690
- Garoon API: [`GET /api/v1/schedule/events`](https://cybozu.dev/ja/garoon/docs/rest-api/schedule/get-schedule-events/)

## Summary

Get all schedule events in the specified range via the LLM and the MCP server.

## Usage

Run the `garoon-get-schedule-events` tool from an MCP client such as Visual Studio Code or Cursor, or from MCP Inspector (Tools > `garoon-get-schedule-events`), to search for schedule events within a specific time period. See the [README](../../../README_en.md) for the setup.

## Input

| Property    | Required | Data type | Example                       | Description                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
| ----------- | -------- | --------- | ----------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| rangeStart  | Yes      | `string`  | `"2025-09-04T12:00:00+09:00"` | Start date and time of the range in RFC 3339 format.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |
| rangeEnd    | Yes      | `string`  | `"2025-09-04T18:00:00+09:00"` | End date and time of the range in RFC 3339 format.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |
| target      | Yes      | `string`  | `"1"`                         | ID to use for filtering the events. Specify a Garoon user ID or an organization ID to get the events in which that user or organization is an attendee or a shared-with target, or a facility ID to get the events that use that facility.                                                                                                                                                                                                                                                                                                             |
| targetType  | No       | `string`  | `"user"`                      | The type of the ID specified in `target`. Specify `user`, `organization`, or `facility`. The default value is `user`.                                                                                                                                                                                                                                                                                                                                                                                                                                  |
| showPrivate | No       | `boolean` | `true`                        | Whether to get the events that the user who runs the API does not have permission to view: private events in which the user is not an attendee, and events that the user is not allowed to view by the user rights of Scheduler. Specify `true` to get them or `false` not to get them. The properties that can be obtained for such events are restricted. See <https://cybozu.dev/ja/garoon/docs/overview/schedule-object/#private> for details. The default value is `true`. When Public Only Mode is enabled, this value is overridden to `false`. |
| limit       | No       | `number`  | `10`                          | Maximum number of events to return. Specify an integer between 1 and 1,000. If omitted, the default value is 100.                                                                                                                                                                                                                                                                                                                                                                                                                                      |
| offset      | No       | `number`  | `0`                           | Number of events to skip from the beginning. Specify an integer of 0 or greater. If omitted, the default value is 0.                                                                                                                                                                                                                                                                                                                                                                                                                                   |

See [Date and time](../date-time.md) for the format of a date and time value.

## Output

| Property                                        | Data type | Description                                                                                                                        |
| ----------------------------------------------- | --------- | ---------------------------------------------------------------------------------------------------------------------------------- |
| events                                          | `array`   | List of the events in the specified range.                                                                                         |
| events[].id                                     | `string`  | Event ID (numeric string).                                                                                                         |
| events[].eventType                              | `string`  | Event type: `REGULAR`, `ALL_DAY`, `TEMPORARY`, or `REPEATING`. Optional.                                                           |
| events[].eventMenu                              | `string`  | Event menu. Optional.                                                                                                              |
| events[].subject                                | `string`  | Event title.                                                                                                                       |
| events[].notes                                  | `string`  | Notes of the event. Optional.                                                                                                      |
| events[].visibilityType                         | `string`  | Visibility type: `PUBLIC` or `PRIVATE`. Optional.                                                                                  |
| events[].isStartOnly                            | `boolean` | Whether the event has only a start date and time. Optional.                                                                        |
| events[].isAllDay                               | `boolean` | Whether the event lasts all day. Optional.                                                                                         |
| events[].start                                  | `object`  | Start of the event.                                                                                                                |
| events[].start.dateTime                         | `string`  | Start date and time in RFC 3339 format, with the offset of the time zone of the executing user (e.g. `2025-08-29T12:00:00+09:00`). |
| events[].start.timeZone                         | `string`  | Time zone of the start date and time (e.g. `Asia/Tokyo`).                                                                          |
| events[].end                                    | `object`  | End of the event. Optional.                                                                                                        |
| events[].end.dateTime                           | `string`  | End date and time in RFC 3339 format, with the offset of the time zone of the executing user (e.g. `2025-08-29T12:00:00+09:00`).   |
| events[].end.timeZone                           | `string`  | Time zone of the end date and time (e.g. `Asia/Tokyo`).                                                                            |
| events[].attendees                              | `array`   | Attendees of the event. Optional.                                                                                                  |
| events[].attendees[].id                         | `string`  | ID of the attendee (numeric string).                                                                                               |
| events[].attendees[].code                       | `string`  | Login name of the user, or code of the organization.                                                                               |
| events[].attendees[].name                       | `string`  | Display name of the attendee.                                                                                                      |
| events[].attendees[].type                       | `string`  | Attendee type (e.g. `USER`, `ORGANIZATION`).                                                                                       |
| events[].attendees[].attendanceResponse         | `object`  | Attendance response of the attendee. Optional.                                                                                     |
| events[].attendees[].attendanceResponse.status  | `string`  | Attendance status (e.g. `PENDING`).                                                                                                |
| events[].attendees[].attendanceResponse.comment | `string`  | Comment of the attendee on the attendance. Optional.                                                                               |
| events[].facilities                             | `array`   | Facilities of the event. Optional.                                                                                                 |
| events[].facilities[].id                        | `string`  | Facility ID (numeric string).                                                                                                      |
| events[].facilities[].code                      | `string`  | Facility code.                                                                                                                     |
| events[].facilities[].name                      | `string`  | Facility name.                                                                                                                     |
| events[].facilities[].notes                     | `string`  | Notes about the facility. Optional.                                                                                                |
| events[].facilityUsingPurpose                   | `string`  | Purpose of the facility use. Optional.                                                                                             |
| events[].watchers                               | `array`   | Users, organizations, or roles that the event is shared with. Optional.                                                            |
| events[].watchers[].type                        | `string`  | Watcher type: `ORGANIZATION`, `USER`, or `ROLE`.                                                                                   |
| events[].watchers[].id                          | `string`  | ID of the watcher (numeric string).                                                                                                |
| events[].watchers[].code                        | `string`  | Code of the watcher.                                                                                                               |
| events[].watchers[].name                        | `string`  | Name of the watcher.                                                                                                               |
| hasNext                                         | `boolean` | `true` if there are more events after the returned ones; otherwise `false`.                                                        |

See [Date and time](../date-time.md) for the format of a date and time value.

## Example request

LLM prompt:

```text
Find all schedule events for cybozu between Sep 1st and Sep 15th, 2025
```

Request input:

```json
{
  "rangeStart": "2025-09-01T00:00:00+09:00",
  "rangeEnd": "2025-09-15T23:59:59+09:00",
  "showPrivate": true,
  "target": "2",
  "targetType": "user"
}
```

## Example response

LLM response:

```text
I found 3 schedule events for cybozu between September 1st and September 15th, 2025:

1. 1on1 (ID: 47)
   - Date: September 2, 2025, from 16:00 (JST), start time only
   - Event menu: holiday
   - Visibility: Private
   - Notes: hello

2. 1on1 (ID: 51)
   - Date: September 2, 2025, all day
   - Event menu: holiday
   - Notes: hello

3. Meeting with u1, u20, cybozu (ID: 83)
   - Date: September 13, 2025, 16:00-17:00 (JST)
   - Attendees: u1, u20, cybozu
   - Visibility: Public

There are no additional results available (hasNext: false).
```

MCP server response:

```json
{
  "result": {
    "events": [
      {
        "id": "47",
        "eventType": "REGULAR",
        "eventMenu": "holiday",
        "subject": "1on1",
        "notes": "hello",
        "visibilityType": "PRIVATE",
        "isStartOnly": true,
        "isAllDay": false,
        "start": {
          "dateTime": "2025-09-02T16:00:00+09:00",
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
        "facilities": []
      },
      {
        "id": "51",
        "eventType": "ALL_DAY",
        "eventMenu": "holiday",
        "subject": "1on1",
        "notes": "hello",
        "isStartOnly": false,
        "isAllDay": true,
        "start": {
          "dateTime": "2025-09-02T00:00:00+09:00",
          "timeZone": "Asia/Tokyo"
        },
        "end": {
          "dateTime": "2025-09-02T23:59:59+09:00",
          "timeZone": "Asia/Tokyo"
        },
        "attendees": [
          {
            "id": "2",
            "code": "cybozu",
            "name": "cybozu",
            "type": "USER"
          }
        ]
      },
      {
        "id": "83",
        "eventType": "REGULAR",
        "eventMenu": "",
        "subject": "Meeting with u1, u20, cybozu",
        "notes": "",
        "visibilityType": "PUBLIC",
        "isStartOnly": false,
        "isAllDay": false,
        "start": {
          "dateTime": "2025-09-13T16:00:00+09:00",
          "timeZone": "Asia/Tokyo"
        },
        "end": {
          "dateTime": "2025-09-13T17:00:00+09:00",
          "timeZone": "Asia/Tokyo"
        },
        "attendees": [
          {
            "id": "4",
            "code": "u1",
            "name": "u1",
            "type": "USER"
          },
          {
            "id": "23",
            "code": "u20",
            "name": "u20",
            "type": "USER"
          },
          {
            "id": "2",
            "code": "cybozu",
            "name": "cybozu",
            "type": "USER"
          }
        ],
        "facilities": []
      }
    ],
    "hasNext": false
  }
}
```

## Public Only Mode

When Public Only Mode (`GAROON_PUBLIC_ONLY`) is enabled, the tool sends `showPrivate=false` to the Garoon API regardless of the input, and returns only the events whose `visibilityType` is `PUBLIC`. See [Configuration](../configuration.md) for the mode.

## Errors

Validation errors follow the errors of [`GET /api/v1/schedule/events`](https://cybozu.dev/ja/garoon/docs/rest-api/schedule/get-schedule-events/).

See [Tool output](../error-output.md) for the format of an error.
