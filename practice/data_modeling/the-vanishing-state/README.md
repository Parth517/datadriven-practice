# The Vanishing State

*A status column forgets the moment it changes. Model the schema that remembers.*

[Data Modeling · Hard · on DataDriven](https://datadriven.io/problems/the_vanishing_state)

## How it went

| | |
|---|---|
| Solved | 2026-12-08 |
| Accepted | on the first submission |
| Hints | 2 hints |
| Concepts | Attributes, Constraints, Data Types, Dimension Tables, Entities, Event Sourcing, Fact Tables, Foreign Keys, Grain Definition, Immutable Logs, Indexing, Metric Additivity, One-to-Many, Pre-Aggregation, Primary Keys, Star Schema |

## The design

```mermaid
erDiagram
    Support_tickets {
        UUID ticket_id PK
        VARCHAR assigned_to
        VARCHAR priorty
        TIMESTAMP arrived_at
        TIMESTAMP resolved_at
        INT status_id FK
        UUID user_id FK
    }
    ticket_status {
        INT status_id PK
        VARCHAR status_name
    }
    users {
        UUID user_id PK
        TEXT first_name
        TEXT last_name
        DATE date_of_joining
    }
    ticket_history {
        UUID ticket_id FK
        TEXT current_status
        TIMESTAMP status_changed_at
    }
    ticket_status only one optionally to zero or more Support_tickets : "status_id"
    users only one optionally to zero or more Support_tickets : "user_id"
    Support_tickets only one optionally to zero or more ticket_history : "ticket_id"
```

The accepted design is in [`schema.sql`](./schema.sql) as DDL and in [`schema.json`](./schema.json) as JSON.
