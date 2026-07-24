# Metadata Contract

The Retail Lakehouse ingestion framework is driven by metadata stored in
`configs/common/sources.yml`.

## Source-level fields

| Field | Required | Description |
|---|---:|---|
| metadata_version | Yes | Version of the metadata contract |
| source_id | Yes | Stable machine-readable source identifier |
| source_name | Yes | Human-readable source name |
| source_type | Yes | Source connector type |
| enabled | Yes | Enables or disables the source |
| connection | Yes | Connection and authentication settings |
| retry | Yes | Retry and backoff behavior |
| endpoints | Yes | List of datasets exposed by the source |

## Endpoint-level fields

| Field | Required | Description |
|---|---:|---|
| endpoint_id | Yes | Unique identifier for the endpoint |
| enabled | Yes | Enables or disables the endpoint |
| request | Yes | HTTP method, path, headers and parameters |
| pagination | Yes | Pagination behavior |
| destination | Yes | Bronze schema and table |
| ingestion | Yes | Full or incremental loading rules |

## Supported load types

- `full`
- `incremental`

## Supported write modes

- `append`
- `overwrite`
- `merge`

## Naming standards

Source identifiers and table names must:

- Use lowercase characters
- Use underscores instead of spaces
- Remain stable after production deployment
- Avoid environment names such as `dev` or `prod`

Environment-specific catalog names are resolved from the environment
configuration and must not be included in source metadata.