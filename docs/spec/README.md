# Specifications

This directory holds the specifications of the Garoon MCP server.

## Server

| Subject                                                                        | Specification                        |
| ------------------------------------------------------------------------------ | ------------------------------------ |
| Configuration (environment variables and the settings of the MCPB package)     | [configuration.md](configuration.md) |
| Tool output (the structure of a successful output and of an error output)      | [error-output.md](error-output.md)   |
| Date and time (the accepted input form and the time zone of each output value) | [date-time.md](date-time.md)         |

The directory layout of the source code is described in the "Architecture" section of [CLAUDE.md](../../CLAUDE.md).

## Tools

Each document records the specification that was agreed when the tool was created. The directory layout follows `src/applications/`.

| Tool                                 | Specification                                                                      | Backlog ID           |
| ------------------------------------ | ---------------------------------------------------------------------------------- | -------------------- |
| `garoon-get-users`                   | [base/get-garoon-users.md](base/get-garoon-users.md)                               | GTM-19689, GTM-19857 |
| `garoon-get-organizations`           | [base/get-organizations.md](base/get-organizations.md)                             | GTM-19609, GTM-19857 |
| `garoon-get-users-in-organization`   | [base/get-users-in-organization.md](base/get-users-in-organization.md)             | GTM-19613            |
| `garoon-get-bulletin-categories`     | [bulletin/get-bulletin-categories.md](bulletin/get-bulletin-categories.md)         | GTM-21273            |
| `garoon-get-bulletin-topic`          | [bulletin/get-bulletin-topic.md](bulletin/get-bulletin-topic.md)                   | GTM-21273            |
| `garoon-get-bulletin-topics`         | [bulletin/get-bulletin-topics.md](bulletin/get-bulletin-topics.md)                 | GTM-21273            |
| `garoon-create-schedule-event`       | [schedule/create-schedule-event.md](schedule/create-schedule-event.md)             | GTM-19520            |
| `garoon-get-facilities`              | [schedule/get-facilities.md](schedule/get-facilities.md)                           | GTM-19614, GTM-19857 |
| `garoon-get-facilities-in-group`     | [schedule/get-facilities-in-group.md](schedule/get-facilities-in-group.md)         | GTM-20013            |
| `garoon-get-facility-groups`         | [schedule/get-facility-groups.md](schedule/get-facility-groups.md)                 | GTM-20013            |
| `garoon-get-schedule-event-comments` | [schedule/get-schedule-event-comments.md](schedule/get-schedule-event-comments.md) | GTM-21607            |
| `garoon-get-schedule-events`         | [schedule/get-schedule-events.md](schedule/get-schedule-events.md)                 | GTM-19690            |
| `garoon-search-available-times`      | [schedule/search-available-times.md](schedule/search-available-times.md)           | GTM-19521            |

## Status of the specifications

The specifications define the intended behaviour of the server.

- A difference between a specification and the implementation is a defect. Correct the implementation, or revise the specification first when the intended behaviour itself has changed.
- A pull request that changes the behaviour of a tool updates its specification in the same pull request.

## Conventions

- A backlog ID (`GTM-XXXXX`) identifies the backlog item that introduced the specification. The backlog itself is not public.
- The `Required` column of an input table states whether the property must be given.
- `Optional` in the description of an output property means that the property can be absent from the output.
- The values in the examples are sample data.
