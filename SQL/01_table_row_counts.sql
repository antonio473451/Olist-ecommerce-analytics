-- Check the number of rows in each source table
select 'olist_customers_dataset' as table_name, COUNT(*) as row_count
from public.olist_customers_dataset

union all

select 'olist_geolocation_dataset', COUNT(*)
from public.olist_geolocation_dataset

union all

select 'olist_order_items_dataset', COUNT(*)
from public.olist_order_items_dataset

union all

select 'olist_order_payments_dataset', COUNT(*)
from public.olist_order_payments_dataset

union all

select 'olist_order_reviews_dataset', COUNT(*)
from public.olist_order_reviews_dataset

union all

select 'olist_orders_dataset', COUNT(*)
from public.olist_orders_dataset

union all

select 'olist_products_dataset', COUNT(*)
from public.olist_products_dataset

union all

select 'olist_sellers_dataset', COUNT(*)
from public.olist_sellers_dataset

union all

select 'product_category_name_translation', COUNT(*)
from public.product_category_name_translation;

