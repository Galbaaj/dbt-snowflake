{% docs __overview__ %}

# dbt Snowflake Capstone Project

This project transforms the Snowflake TPC-H sample dataset into a structured
analytics layer.

## Source

Raw data is read from:

`SNOWFLAKE_SAMPLE_DATA.TPCH_SF1`

## Layers

### Staging

Staging models rename technical source columns, standardize data types, and add
lightweight mappings.

### Intermediate

The intermediate layer joins orders, customers, and nations into a reusable
order-level dataset.

### Marts

The mart layer contains:

- `fct_orders`
- `dim_customers`

### Testing

The project validates primary keys, accepted values, relationships, null values,
and negative order totals.

{% enddocs %}