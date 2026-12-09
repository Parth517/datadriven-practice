# Open Threads

*Every minute tracked. Every app accounted for.*

[Data Modeling · Easy · on DataDriven](https://datadriven.io/problems/open_threads)

## How it went

| | |
|---|---|
| Solved | 2026-12-09 |
| Accepted | on the first submission |
| Hints | 2 hints |
| Concepts | Cardinality, Data Types, Dimension Tables, Entities, Event Sourcing, Fact Tables, Foreign Keys, Grain Definition, Immutable Logs, Late-Arriving Data, Many-to-Many, One-to-Many, Pre-Aggregation, Primary Keys, Star Schema, Surrogate Keys |

## The design

```mermaid
erDiagram
    users {
        UUID user_id PK
        VARCHAR first_name
        VARCHAR last_name
        DATE date_of_joininig
    }
    applications {
        UUID application_id PK
        VARCHAR application_name
        DATE created_at
    }
    users_applications_session {
        UUID session_id PK
        UUID user_id FK
        UUID application_id FK
        TIMESTAMP session_start_time
        TIMESTAMP session_end_time
        INT status_id FK
    }
    session_status {
        INT session_id PK
        TEXT session_status
    }
    users only one optionally to zero or more users_applications_session : "user_id"
    applications only one optionally to zero or more users_applications_session : "application_id"
    session_status only one optionally to zero or more users_applications_session : "status_id = session_id"
```

The accepted design is in [`schema.sql`](./schema.sql) as DDL and in [`schema.json`](./schema.json) as JSON.
