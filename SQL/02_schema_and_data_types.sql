-- Check schema and data types for Olist source tables
SELECT
    table_name,
    ordinal_position,
    column_name,
    data_type,
    is_nullable
FROM information_schema.columns
WHERE table_schema = 'public' AND table_name IN 
('olist_customers_dataset', 'olist_geolocation_dataset',
'olist_order_items_dataset', 'olist_order_payments_dataset', 
'olist_order_reviews_dataset', 'olist_orders_dataset', 
'olist_products_dataset', 'olist_sellers_dataset', 
'product_category_name_translation')
ORDER BY
    table_name,
    ordinal_position;



