-- Fails if any order has a zero or negative total
select order_id, total_price
from {{ ref('fct_orders') }}
where total_price <= 0