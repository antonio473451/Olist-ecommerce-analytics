-- Check missing values (NULL, empty, and whitespace-only strings)
-- in the nine Olist source tables

SELECT
    'olist_customers_dataset' AS table_name,
    column_data.key AS column_name,
    COUNT(*) AS total_rows,
    COUNT(*) FILTER (
        WHERE column_data.value = 'null'::jsonb
           OR BTRIM(column_data.value #>> '{}') = ''
    ) AS missing_count,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE column_data.value = 'null'::jsonb
               OR BTRIM(column_data.value #>> '{}') = ''
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS missing_pct
FROM public.olist_customers_dataset AS t
CROSS JOIN LATERAL jsonb_each(to_jsonb(t)) AS column_data(key, value)
GROUP BY
    column_data.key

UNION ALL

SELECT
    'olist_geolocation_dataset' AS table_name,
    column_data.key AS column_name,
    COUNT(*) AS total_rows,
    COUNT(*) FILTER (
        WHERE column_data.value = 'null'::jsonb
           OR BTRIM(column_data.value #>> '{}') = ''
    ) AS missing_count,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE column_data.value = 'null'::jsonb
               OR BTRIM(column_data.value #>> '{}') = ''
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS missing_pct
FROM public.olist_geolocation_dataset AS t
CROSS JOIN LATERAL jsonb_each(to_jsonb(t)) AS column_data(key, value)
GROUP BY
    column_data.key

UNION ALL

SELECT
    'olist_order_items_dataset' AS table_name,
    column_data.key AS column_name,
    COUNT(*) AS total_rows,
    COUNT(*) FILTER (
        WHERE column_data.value = 'null'::jsonb
           OR BTRIM(column_data.value #>> '{}') = ''
    ) AS missing_count,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE column_data.value = 'null'::jsonb
               OR BTRIM(column_data.value #>> '{}') = ''
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS missing_pct
FROM public.olist_order_items_dataset AS t
CROSS JOIN LATERAL jsonb_each(to_jsonb(t)) AS column_data(key, value)
GROUP BY
    column_data.key

UNION ALL

SELECT
    'olist_order_payments_dataset' AS table_name,
    column_data.key AS column_name,
    COUNT(*) AS total_rows,
    COUNT(*) FILTER (
        WHERE column_data.value = 'null'::jsonb
           OR BTRIM(column_data.value #>> '{}') = ''
    ) AS missing_count,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE column_data.value = 'null'::jsonb
               OR BTRIM(column_data.value #>> '{}') = ''
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS missing_pct
FROM public.olist_order_payments_dataset AS t
CROSS JOIN LATERAL jsonb_each(to_jsonb(t)) AS column_data(key, value)
GROUP BY
    column_data.key

UNION ALL

SELECT
    'olist_order_reviews_dataset' AS table_name,
    column_data.key AS column_name,
    COUNT(*) AS total_rows,
    COUNT(*) FILTER (
        WHERE column_data.value = 'null'::jsonb
           OR BTRIM(column_data.value #>> '{}') = ''
    ) AS missing_count,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE column_data.value = 'null'::jsonb
               OR BTRIM(column_data.value #>> '{}') = ''
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS missing_pct
FROM public.olist_order_reviews_dataset AS t
CROSS JOIN LATERAL jsonb_each(to_jsonb(t)) AS column_data(key, value)
GROUP BY
    column_data.key

UNION ALL

SELECT
    'olist_orders_dataset' AS table_name,
    column_data.key AS column_name,
    COUNT(*) AS total_rows,
    COUNT(*) FILTER (
        WHERE column_data.value = 'null'::jsonb
           OR BTRIM(column_data.value #>> '{}') = ''
    ) AS missing_count,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE column_data.value = 'null'::jsonb
               OR BTRIM(column_data.value #>> '{}') = ''
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS missing_pct
FROM public.olist_orders_dataset AS t
CROSS JOIN LATERAL jsonb_each(to_jsonb(t)) AS column_data(key, value)
GROUP BY
    column_data.key

UNION ALL

SELECT
    'olist_products_dataset' AS table_name,
    column_data.key AS column_name,
    COUNT(*) AS total_rows,
    COUNT(*) FILTER (
        WHERE column_data.value = 'null'::jsonb
           OR BTRIM(column_data.value #>> '{}') = ''
    ) AS missing_count,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE column_data.value = 'null'::jsonb
               OR BTRIM(column_data.value #>> '{}') = ''
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS missing_pct
FROM public.olist_products_dataset AS t
CROSS JOIN LATERAL jsonb_each(to_jsonb(t)) AS column_data(key, value)
GROUP BY
    column_data.key

UNION ALL

SELECT
    'olist_sellers_dataset' AS table_name,
    column_data.key AS column_name,
    COUNT(*) AS total_rows,
    COUNT(*) FILTER (
        WHERE column_data.value = 'null'::jsonb
           OR BTRIM(column_data.value #>> '{}') = ''
    ) AS missing_count,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE column_data.value = 'null'::jsonb
               OR BTRIM(column_data.value #>> '{}') = ''
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS missing_pct
FROM public.olist_sellers_dataset AS t
CROSS JOIN LATERAL jsonb_each(to_jsonb(t)) AS column_data(key, value)
GROUP BY
    column_data.key

UNION ALL

SELECT
    'product_category_name_translation' AS table_name,
    column_data.key AS column_name,
    COUNT(*) AS total_rows,
    COUNT(*) FILTER (
        WHERE column_data.value = 'null'::jsonb
           OR BTRIM(column_data.value #>> '{}') = ''
    ) AS missing_count,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE column_data.value = 'null'::jsonb
               OR BTRIM(column_data.value #>> '{}') = ''
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS missing_pct
FROM public.product_category_name_translation AS t
CROSS JOIN LATERAL jsonb_each(to_jsonb(t)) AS column_data(key, value)
GROUP BY
    column_data.key

ORDER BY
    table_name,
    column_name;



















