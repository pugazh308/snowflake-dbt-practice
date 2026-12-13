with orders as (
    select * from {{ ref('stg_tpch__orders') }}
),

customers as (
    select * from {{ ref('int_customers_with_geography') }}
)

select
    orders.order_id,
    orders.customer_id,
    orders.order_date,
    orders.order_status,
    orders.order_priority,
    orders.total_price,
    customers.market_segment,
    customers.nation_name,
    customers.region_name
from orders
left join customers on orders.customer_id = customers.customer_id