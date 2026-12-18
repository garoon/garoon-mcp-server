# Configuration

## Summary

The Garoon MCP server reads its configuration from environment variables once at startup. `src/config.ts` validates every variable and exposes the result as a single configuration object. If the validation fails, the server does not start.

## Environment variables

| Variable                     | Required | Example                             | Description                                                                                          |
| ---------------------------- | -------- | ----------------------------------- | ---------------------------------------------------------------------------------------------------- |
| `GAROON_BASE_URL`            | Yes      | `https://example.cybozu.com/g`      | Base URL of the Garoon environment. It must be a valid URL that starts with `http://` or `https://`. |
| `GAROON_USERNAME`            | Yes      | `username`                          | Garoon login name. It must not be empty.                                                             |
| `GAROON_PASSWORD`            | Yes      | `password`                          | Garoon login password. It must not be empty.                                                         |
| `GAROON_BASIC_AUTH_USERNAME` | No       | `username`                          | User name for Basic Authentication, for sites that require it.                                       |
| `GAROON_BASIC_AUTH_PASSWORD` | No       | `password`                          | Password for Basic Authentication.                                                                   |
| `GAROON_PFX_FILE_PATH`       | No       | `/absolute/path/to/certificate.pfx` | Path to the PFX file of the client certificate.                                                      |
| `GAROON_PFX_FILE_PASSWORD`   | No       | `pfx_password`                      | Password of the PFX file.                                                                            |
| `GAROON_PUBLIC_ONLY`         | No       | `true`                              | Enables Public Only Mode. The default is disabled.                                                   |
| `https_proxy`                | No       | `http://proxy.example.com:8080`     | Proxy URL for the requests to Garoon.                                                                |
| `http_proxy`                 | No       | `http://proxy.example.com:8080`     | Proxy URL that is used when `https_proxy` is not set.                                                |

## Validation rules

- An empty string in an optional variable other than `GAROON_PUBLIC_ONLY` is treated as unset. Environments such as Docker Compose, CI, and the MCPB package declare optional variables with an empty value.
- `GAROON_BASIC_AUTH_USERNAME` and `GAROON_BASIC_AUTH_PASSWORD` must be set together, or both left unset.
- `GAROON_PFX_FILE_PATH` and `GAROON_PFX_FILE_PASSWORD` must be set together, or both left unset.
- Only the exact string `true` enables `GAROON_PUBLIC_ONLY`. Any other value, including `1`, `yes`, and `TRUE`, leaves the mode disabled.
- When both `https_proxy` and `http_proxy` are set, `https_proxy` takes precedence.

## Errors

When the validation fails, startup fails with the following message. Every violated rule is listed on its own line.

```text
Invalid Garoon MCP server configuration:
- GAROON_BASE_URL: GAROON_BASE_URL must be a valid URL
- GAROON_USERNAME: GAROON_USERNAME is required

Please set the listed environment variables and restart the server.
```

| Cause                                                          | Error message                                                                                      |
| -------------------------------------------------------------- | -------------------------------------------------------------------------------------------------- |
| `GAROON_BASE_URL` is missing or is not a valid URL.            | GAROON_BASE_URL must be a valid URL                                                                |
| `GAROON_BASE_URL` does not start with `http://` or `https://`. | GAROON_BASE_URL must start with http:// or https://                                                |
| `GAROON_USERNAME` is missing.                                  | GAROON_USERNAME is required                                                                        |
| `GAROON_USERNAME` is an empty string.                          | GAROON_USERNAME must not be empty                                                                  |
| `GAROON_PASSWORD` is missing.                                  | GAROON_PASSWORD is required                                                                        |
| `GAROON_PASSWORD` is an empty string.                          | GAROON_PASSWORD must not be empty                                                                  |
| Only one of the Basic Authentication variables is set.         | GAROON_BASIC_AUTH_USERNAME and GAROON_BASIC_AUTH_PASSWORD must be set together, or both left unset |
| Only one of the PFX variables is set.                          | GAROON_PFX_FILE_PATH and GAROON_PFX_FILE_PASSWORD must be set together, or both left unset         |

## Public Only Mode

When `GAROON_PUBLIC_ONLY` is enabled, the server does not return the content of non-public Garoon data. The mode affects the following tools.

| Tool                                 | Behaviour when the mode is enabled                                                                                               |
| ------------------------------------ | -------------------------------------------------------------------------------------------------------------------------------- |
| `garoon-get-schedule-events`         | The `showPrivate` input is overridden to `false`, and only the events whose `visibilityType` is `PUBLIC` are returned.           |
| `garoon-get-schedule-event-comments` | The event is looked up first. If its `visibilityType` is not `PUBLIC`, the tool fails with an error that names Public Only Mode. |

Behaviour that only depends on non-public data is not affected. `garoon-search-available-times` still treats private events as busy time, and `garoon-create-schedule-event` still accepts `visibilityType: "PRIVATE"`.

## Settings of the MCPB package

The MCPB package (`manifest.json`) maps each setting of the installation dialog to an environment variable.

| Setting             | Key in `user_config`         | Environment variable         | Required | Sensitive |
| ------------------- | ---------------------------- | ---------------------------- | -------- | --------- |
| Garoon Base URL     | `garoon_base_url`            | `GAROON_BASE_URL`            | Yes      | No        |
| Garoon Username     | `garoon_username`            | `GAROON_USERNAME`            | Yes      | No        |
| Garoon Password     | `garoon_password`            | `GAROON_PASSWORD`            | Yes      | Yes       |
| HTTPS Proxy         | `https_proxy`                | `https_proxy`                | No       | No        |
| PFX File Path       | `garoon_pfx_file_path`       | `GAROON_PFX_FILE_PATH`       | No       | No        |
| PFX File Password   | `garoon_pfx_file_password`   | `GAROON_PFX_FILE_PASSWORD`   | No       | Yes       |
| Basic Auth Username | `garoon_basic_auth_username` | `GAROON_BASIC_AUTH_USERNAME` | No       | No        |
| Basic Auth Password | `garoon_basic_auth_password` | `GAROON_BASIC_AUTH_PASSWORD` | No       | Yes       |
| Public Only Mode    | `garoon_public_only`         | `GAROON_PUBLIC_ONLY`         | No       | No        |

- An optional string setting that the user leaves blank reaches the server as an empty string, which the server treats as unset.
- `Public Only Mode` is a boolean setting. It reaches the server as the string `true` or `false`.
- `http_proxy` has no setting in the MCPB package.
