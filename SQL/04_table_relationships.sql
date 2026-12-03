-- Relationship 1: customers and orders
-- Key: customer_id

-- Check for orders without a matching customer
SELECT
    COUNT(*) AS orphan_orders
FROM public.olist_orders_dataset AS o
LEFT JOIN public.olist_customers_dataset AS c
    ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

-- Check whether customer_id is unique in customers
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT customer_id) AS distinct_customer_ids
FROM public.olist_customers_dataset;

-- Check whether customer_id is unique in orders
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT customer_id) AS distinct_customer_ids
FROM public.olist_orders_dataset;

-- Relationship 2: orders and order items
-- Key: order_id

-- Check for order items without a matching order
SELECT
    COUNT(*) AS orphan_order_items
FROM public.olist_order_items_dataset AS oi
LEFT JOIN public.olist_orders_dataset AS o
    ON oi.order_id = o.order_id
WHERE o.order_id IS NULL;

-- Check whether order_id is unique in orders
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT order_id) AS distinct_order_ids
FROM public.olist_orders_dataset;

-- Check whether order_id is unique in order items
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT order_id) AS distinct_order_ids
FROM public.olist_order_items_dataset;


-- Relationship 3: orders and order payments
-- Key: order_id

-- Check for payments without a matching order
SELECT
    COUNT(*) AS orphan_payments
FROM public.olist_order_payments_dataset AS op
LEFT JOIN public.olist_orders_dataset AS o
    ON op.order_id = o.order_id
WHERE o.order_id IS NULL;

-- Check whether order_id is unique in orders
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT order_id) AS distinct_order_ids
FROM public.olist_orders_dataset;

-- Check whether order_id is unique in order payments
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT order_id) AS distinct_order_ids
FROM public.olist_order_payments_dataset;


-- Relationship 4: orders and order reviews
-- Key: order_id

-- Check for reviews without a matching order
SELECT
    COUNT(*) AS orphan_reviews
FROM public.olist_order_reviews_dataset AS r
LEFT JOIN public.olist_orders_dataset AS o
    ON r.order_id = o.order_id
WHERE o.order_id IS NULL;

-- Check whether order_id is unique in orders
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT order_id) AS distinct_order_ids
FROM public.olist_orders_dataset;

-- Check whether order_id is unique in order reviews
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT order_id) AS distinct_order_ids
FROM public.olist_order_reviews_dataset;


-- Relationship 5: products and order items
-- Key: product_id

-- Check for order items without a matching product
SELECT
    COUNT(*) AS orphan_order_items
FROM public.olist_order_items_dataset AS oi
LEFT JOIN public.olist_products_dataset AS p
    ON oi.product_id = p.product_id
WHERE p.product_id IS NULL;

-- Check whether product_id is unique in products
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT product_id) AS distinct_product_ids
FROM public.olist_products_dataset;

-- Check whether product_id is unique in order items
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT product_id) AS distinct_product_ids
FROM public.olist_order_items_dataset;


-- Relationship 6: sellers and order items
-- Key: seller_id

-- Check for order items without a matching seller
SELECT
    COUNT(*) AS orphan_order_items
FROM public.olist_order_items_dataset AS oi
LEFT JOIN public.olist_sellers_dataset AS s
    ON oi.seller_id = s.seller_id
WHERE s.seller_id IS NULL;

-- Check whether seller_id is unique in sellers
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT seller_id) AS distinct_seller_ids
FROM public.olist_sellers_dataset;

-- Check whether seller_id is unique in order items
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT seller_id) AS distinct_seller_ids
FROM public.olist_order_items_dataset;


-- Relationship 7: product category translations and products
-- Key: product_category_name

-- Check for products with a category that has no English translation
SELECT
    COUNT(*) AS products_without_category_translation
FROM public.olist_products_dataset AS p
LEFT JOIN public.product_category_name_translation AS t
    ON p.product_category_name = t.product_category_name
WHERE p.product_category_name IS NOT NULL
  AND t.product_category_name IS NULL;

-- Check whether product_category_name is unique in the translation table
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT product_category_name) AS distinct_category_names
FROM public.product_category_name_translation;

-- Check how often category names repeat in products
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT product_category_name) AS distinct_category_names
FROM public.olist_products_dataset;


-- Relationship 8: customers and geolocation
-- Key: customer_zip_code_prefix = geolocation_zip_code_prefix

-- Check whether every customer ZIP code exists in geolocation
WITH geolocation_zip_prefixes AS (
    SELECT DISTINCT
        geolocation_zip_code_prefix
    FROM public.olist_geolocation_dataset
)
SELECT
    COUNT(*) AS customers_without_geolocation
FROM public.olist_customers_dataset AS c
LEFT JOIN geolocation_zip_prefixes AS g
    ON c.customer_zip_code_prefix = g.geolocation_zip_code_prefix
WHERE c.customer_zip_code_prefix IS NOT NULL
  AND g.geolocation_zip_code_prefix IS NULL;

-- Check how often ZIP code prefixes repeat in customers
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT customer_zip_code_prefix) AS distinct_zip_code_prefixes
FROM public.olist_customers_dataset;

-- Check how often ZIP code prefixes repeat in geolocation
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT geolocation_zip_code_prefix) AS distinct_zip_code_prefixes
FROM public.olist_geolocation_dataset;


-- Relationship 9: sellers and geolocation
-- Key: seller_zip_code_prefix = geolocation_zip_code_prefix

-- Check whether every seller ZIP code exists in geolocation
WITH geolocation_zip_prefixes AS (
    SELECT DISTINCT
        geolocation_zip_code_prefix
    FROM public.olist_geolocation_dataset
)
SELECT
    COUNT(*) AS sellers_without_geolocation
FROM public.olist_sellers_dataset AS s
LEFT JOIN geolocation_zip_prefixes AS g
    ON s.seller_zip_code_prefix = g.geolocation_zip_code_prefix
WHERE s.seller_zip_code_prefix IS NOT NULL
  AND g.geolocation_zip_code_prefix IS NULL;

-- Check how often ZIP code prefixes repeat in sellers
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT seller_zip_code_prefix) AS distinct_zip_code_prefixes
FROM public.olist_sellers_dataset;

-- Check how often ZIP code prefixes repeat in geolocation
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT geolocation_zip_code_prefix) AS distinct_zip_code_prefixes
FROM public.olist_geolocation_dataset;