# garoon-search-available-times

- Backlog ID: GTM-19521
- Garoon API: [`POST /api/v1/schedule/searchAvailableTimes`](https://cybozu.dev/ja/garoon/docs/rest-api/schedule/search-available-times/)

## Summary

Search for available times of attendees and facilities via the LLM and the MCP server.

## Usage

Run the `garoon-search-available-times` tool from an MCP client such as Visual Studio Code or Cursor, or from MCP Inspector (Tools > `garoon-search-available-times`), to search for available times. See the [README](../../../README_en.md) for the setup.

## Input

| Property                | Required | Data type | Example                                                                          | Description                                                                                                                                                                                                    |
| ----------------------- | -------- | --------- | -------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| timeRanges              | Yes      | `array`   | `[{ "start": "2025-09-04T12:00:00+09:00", "end": "2025-09-04T18:00:00+09:00" }]` | Time ranges to search for available times. At least one time range is required.                                                                                                                                |
| timeRanges[].start      | Yes      | `string`  | `"2025-09-04T12:00:00+09:00"`                                                    | Start date and time in RFC 3339 format.                                                                                                                                                                        |
| timeRanges[].end        | Yes      | `string`  | `"2025-09-04T18:00:00+09:00"`                                                    | End date and time in RFC 3339 format.                                                                                                                                                                          |
| timeInterval            | Yes      | `number`  | `60`                                                                             | Time interval in minutes. Specify an integer between 1 and 1,439.                                                                                                                                              |
| attendees               | No       | `array`   | `[{ "id": "1", "type": "USER", "code": "cybozu" }]`                              | List of attendees. Required if `facilities` is not specified.                                                                                                                                                  |
| attendees[].id          | No       | `string`  | `"1"`                                                                            | Organization ID for `ORGANIZATION`, or Garoon user ID for `USER`. Required if `attendees[].code` is not specified.                                                                                             |
| attendees[].type        | Yes      | `string`  | `"USER"`                                                                         | Attendee type. Specify `ORGANIZATION` or `USER`.                                                                                                                                                               |
| attendees[].code        | No       | `string`  | `"cybozu"`                                                                       | Organization code for `ORGANIZATION`, or Garoon user name (login name) for `USER`. For the packaged version of Garoon, the login name must be set to be public. Required if `attendees[].id` is not specified. |
| facilities              | No       | `array`   | `[{ "id": "1", "code": "f1" }, { "id": "2", "code": "f2" }]`                     | Facilities to search. Required if `attendees` is not specified.                                                                                                                                                |
| facilities[].id         | No       | `string`  | `"1"`                                                                            | Facility ID. Required if `facilities[].code` is not specified.                                                                                                                                                 |
| facilities[].code       | No       | `string`  | `"f1"`                                                                           | Facility code. Required if `facilities[].id` is not specified.                                                                                                                                                 |
| facilitySearchCondition | No       | `string`  | `"OR"`                                                                           | Logical operator for combining multiple facility search conditions. Specify `AND` or `OR`. If omitted, the server does not send it and the default of the Garoon API applies.                                  |

When both `id` and `code` are specified for an attendee or a facility, only `id` is sent to the Garoon API.

See [Date and time](../date-time.md) for the format of a date and time value.

## Output

| Property                        | Data type | Description                                                                                                                        |
| ------------------------------- | --------- | ---------------------------------------------------------------------------------------------------------------------------------- |
| availableTimes                  | `array`   | List of available time slots.                                                                                                      |
| availableTimes[].start          | `object`  | Start of the time slot.                                                                                                            |
| availableTimes[].start.dateTime | `string`  | Start date and time in RFC 3339 format, with the offset of the time zone of the executing user (e.g. `2025-09-04T12:30:00+09:00`). |
| availableTimes[].start.timeZone | `string`  | Time zone of the start date and time (e.g. `Asia/Tokyo`).                                                                          |
| availableTimes[].end            | `object`  | End of the time slot.                                                                                                              |
| availableTimes[].end.dateTime   | `string`  | End date and time in RFC 3339 format, with the offset of the time zone of the executing user (e.g. `2025-09-04T12:30:00+09:00`).   |
| availableTimes[].end.timeZone   | `string`  | Time zone of the end date and time (e.g. `Asia/Tokyo`).                                                                            |
| availableTimes[].facility       | `object`  | Facility that is available in the time slot. Optional.                                                                             |
| availableTimes[].facility.id    | `string`  | Facility ID (numeric string).                                                                                                      |
| availableTimes[].facility.code  | `string`  | Facility code.                                                                                                                     |
| availableTimes[].facility.name  | `string`  | Facility name.                                                                                                                     |
| availableTimes[].facility.notes | `string`  | Notes about the facility. Optional.                                                                                                |

See [Date and time](../date-time.md) for the format of a date and time value.

## Example request

LLM prompt:

```text
Please help me search available time slots for the administrator today with a 1 hour interval and facilities (f1 with id 1 and f2 with id 2) using OR condition.
```

Request input:

```json
{
  "timeRanges": [
    {
      "start": "2025-09-04T12:00:00+09:00",
      "end": "2025-09-04T18:00:00+09:00"
    }
  ],
  "timeInterval": 60,
  "attendees": [
    {
      "id": "1",
      "type": "USER",
      "code": "c000001"
    }
  ],
  "facilities": [
    {
      "id": "1",
      "code": "f1"
    },
    {
      "id": "2",
      "code": "f2"
    }
  ],
  "facilitySearchCondition": "OR"
}
```

## Example response

LLM response:

```text
Search Results for Available Time Slots:
User: Administrator (ID: 1)
Date: September 4th, 2025
Search Time: 12:00 PM - 6:00 PM (JST)
Time Interval: 1 hour (60 minutes)
Facilities: f1 (ID: 1) and f2 (ID: 2) with OR condition
Available Time Slots Found:
Facility f1 (f1) - 4 available slots:
12:30 PM - 1:30 PM (1 hour)
1:30 PM - 2:30 PM (1 hour)
4:00 PM - 5:00 PM (1 hour)
5:00 PM - 6:00 PM (1 hour)
Facility f2 (f2) - 4 available slots:
12:00 PM - 1:00 PM (1 hour)
1:00 PM - 2:00 PM (1 hour)
4:00 PM - 5:00 PM (1 hour)
5:00 PM - 6:00 PM (1 hour)
```

MCP server response:

```json
{
  "result": {
    "availableTimes": [
      {
        "start": {
          "dateTime": "2025-09-04T12:30:00+09:00",
          "timeZone": "Asia/Tokyo"
        },
        "end": {
          "dateTime": "2025-09-04T13:30:00+09:00",
          "timeZone": "Asia/Tokyo"
        },
        "facility": {
          "id": "1",
          "code": "f1",
          "name": "f1"
        }
      },
      {
        "start": {
          "dateTime": "2025-09-04T13:30:00+09:00",
          "timeZone": "Asia/Tokyo"
        },
        "end": {
          "dateTime": "2025-09-04T14:30:00+09:00",
          "timeZone": "Asia/Tokyo"
        },
        "facility": {
          "id": "1",
          "code": "f1",
          "name": "f1"
        }
      },
      {
        "start": {
          "dateTime": "2025-09-04T16:00:00+09:00",
          "timeZone": "Asia/Tokyo"
        },
        "end": {
          "dateTime": "2025-09-04T17:00:00+09:00",
          "timeZone": "Asia/Tokyo"
        },
        "facility": {
          "id": "1",
          "code": "f1",
          "name": "f1"
        }
      },
      {
        "start": {
          "dateTime": "2025-09-04T17:00:00+09:00",
          "timeZone": "Asia/Tokyo"
        },
        "end": {
          "dateTime": "2025-09-04T18:00:00+09:00",
          "timeZone": "Asia/Tokyo"
        },
        "facility": {
          "id": "1",
          "code": "f1",
          "name": "f1"
        }
      },
      {
        "start": {
          "dateTime": "2025-09-04T12:00:00+09:00",
          "timeZone": "Asia/Tokyo"
        },
        "end": {
          "dateTime": "2025-09-04T13:00:00+09:00",
          "timeZone": "Asia/Tokyo"
        },
        "facility": {
          "id": "2",
          "code": "f2",
          "name": "f2"
        }
      },
      {
        "start": {
          "dateTime": "2025-09-04T13:00:00+09:00",
          "timeZone": "Asia/Tokyo"
        },
        "end": {
          "dateTime": "2025-09-04T14:00:00+09:00",
          "timeZone": "Asia/Tokyo"
        },
        "facility": {
          "id": "2",
          "code": "f2",
          "name": "f2"
        }
      },
      {
        "start": {
          "dateTime": "2025-09-04T16:00:00+09:00",
          "timeZone": "Asia/Tokyo"
        },
        "end": {
          "dateTime": "2025-09-04T17:00:00+09:00",
          "timeZone": "Asia/Tokyo"
        },
        "facility": {
          "id": "2",
          "code": "f2",
          "name": "f2"
        }
      },
      {
        "start": {
          "dateTime": "2025-09-04T17:00:00+09:00",
          "timeZone": "Asia/Tokyo"
        },
        "end": {
          "dateTime": "2025-09-04T18:00:00+09:00",
          "timeZone": "Asia/Tokyo"
        },
        "facility": {
          "id": "2",
          "code": "f2",
          "name": "f2"
        }
      }
    ]
  }
}
```

## Errors

Validation errors follow the errors of [`POST /api/v1/schedule/searchAvailableTimes`](https://cybozu.dev/ja/garoon/docs/rest-api/schedule/search-available-times/).

See [Tool output](../error-output.md) for the format of an error.
