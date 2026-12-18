# Date and time

## Summary

Every date and time value of the tools is a string in RFC 3339 format. The input accepts a restricted form of the format. The output always carries the time zone, but the way it is expressed (UTC or an offset) depends on the property.

## Input

The server validates a date and time input before it calls the Garoon API. The accepted form is as follows.

```text
YYYY-MM-DDTHH:MM:SS[.fraction](Z|+HH:MM|-HH:MM)
```

- The date and the time are separated by an uppercase `T`.
- The seconds are required. Fractional seconds are optional.
- The time zone is required. It is either an uppercase `Z` (UTC) or an offset with a colon.

| Value                                                | Result   |
| ---------------------------------------------------- | -------- |
| `2025-09-04T12:00:00+09:00`                          | Accepted |
| `2025-09-04T03:00:00Z`                               | Accepted |
| `2025-09-04T12:00:00.123+09:00`                      | Accepted |
| `2025-09-04T12:00:00` (no time zone)                 | Rejected |
| `2025-09-04T12:00+09:00` (no seconds)                | Rejected |
| `2025-09-04T12:00:00+0900` (offset without a colon)  | Rejected |
| `2025-09-04 12:00:00+09:00` (space as the separator) | Rejected |
| `2025-09-04t12:00:00z` (lowercase `t` or `z`)        | Rejected |
| `2025-09-04` (date only)                             | Rejected |

ISO 8601 permits several of the rejected forms, such as an offset without a colon. A value that is only described as "ISO 8601" is therefore not always accepted.

The following inputs take a date and time value.

| Tool                            | Property                                 |
| ------------------------------- | ---------------------------------------- |
| `garoon-create-schedule-event`  | `start.dateTime`, `end.dateTime`         |
| `garoon-get-schedule-events`    | `rangeStart`, `rangeEnd`                 |
| `garoon-search-available-times` | `timeRanges[].start`, `timeRanges[].end` |

## Output

The server returns the date and time values of the Garoon API without conversion. Every value has whole seconds and an uppercase `T`, and is valid in both RFC 3339 and ISO 8601. The expression of the time zone depends on the property.

| Tool                                 | Property                                                                                   | Time zone                                     | Example                     |
| ------------------------------------ | ------------------------------------------------------------------------------------------ | --------------------------------------------- | --------------------------- |
| `garoon-create-schedule-event`       | `start.dateTime`, `end.dateTime`                                                           | Offset of the time zone of the executing user | `2025-08-29T12:00:00+09:00` |
| `garoon-get-schedule-events`         | `events[].start.dateTime`, `events[].end.dateTime`                                         | Offset of the time zone of the executing user | `2025-08-29T12:00:00+09:00` |
| `garoon-search-available-times`      | `availableTimes[].start.dateTime`, `availableTimes[].end.dateTime`                         | Offset of the time zone of the executing user | `2025-09-04T12:30:00+09:00` |
| `garoon-get-schedule-event-comments` | `comments[].createdAt`                                                                     | UTC                                           | `2026-07-13T03:25:18Z`      |
| `garoon-get-bulletin-topics`         | `topics[].updatedAt`                                                                       | Offset of the time zone of the executing user | `2024-07-27T11:00:00+09:00` |
| `garoon-get-bulletin-topic`          | `topic.createdAt`, `topic.updatedAt`, `topic.publicPeriod.start`, `topic.publicPeriod.end` | UTC                                           | `2024-07-27T02:00:00Z`      |

The two bulletin tools express the same moment differently. For one topic, `garoon-get-bulletin-topics` returns `2024-07-27T11:00:00+09:00` for a user in Japan, and `garoon-get-bulletin-topic` returns `2024-07-27T02:00:00Z`. A client must read the time zone of each value and must not assume that all values use the same one.
