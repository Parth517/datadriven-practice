# A Number for the Seller

*They want a total. Give them the right schema first.*

[Data Modeling · Medium · on DataDriven](https://datadriven.io/problems/a_number_for_the_seller)

## How it went

| | |
|---|---|
| Solved | 2026-12-08 |
| Accepted | on the first submission |
| Hints | 2 hints |
| Concepts | Attributes, Dimension Tables, Fact Tables, Foreign Keys, Grain Definition, Metric Additivity, One-to-Many, Pre-Aggregation, Primary Keys, Star Schema, Surrogate Keys |

## The design

```mermaid
erDiagram
    sellers {
        UUID seller_id PK
        TEXT seller_name
        DATE date_of_joining
        INT seller_rating
    }
    listing {
        UUID listing_id PK
        VARCHAR listing_name
        TIMESTAMP listed_at
        INT status_id FK
        UUID seller_id FK
    }
    listing_status {
        INT status_id PK
        VARCHAR status_name
    }
    sales_line {
        UUID sale_id PK
        UUID listing_id FK
        TIMESTAMP transaction_time
        BIGINT total_amount
        UUID product_id FK
        INT units_sold
    }
    products {
        UUID product_id PK
        UUID seller_id FK
        unspecified listing_id FK
        VARCHAR product_name
        INT stock
    }
    listing_status only one optionally to zero or more listing : "status_id"
    sellers only one optionally to zero or more products : "seller_id"
    listing only one optionally to zero or more products : "listing_id"
    products only one optionally to zero or more sales_line : "product_id"
    sellers only one optionally to zero or more listing : "seller_id"
```

The accepted design is in [`schema.sql`](./schema.sql) as DDL and in [`schema.json`](./schema.json) as JSON.
