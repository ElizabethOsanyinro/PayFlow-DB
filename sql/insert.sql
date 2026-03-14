-- CUSTOMERS

INSERT INTO customers (customer_id, name, country, email)
SELECT 
    ROW_NUMBER() OVER (ORDER BY rc.customer_id) as customer_id,
    rc.customer_id as name,
    'Brazil' as country,
    CONCAT(rc.customer_id, '@customer.payflow.com') as email
FROM (
    -- Get unique customers (some appear multiple times in raw data)
    SELECT DISTINCT customer_id
    FROM raw_customers
) rc;

--MERCHANTS
INSERT INTO merchants (merchant_id, business_name, category, country)
SELECT 
    ROW_NUMBER() OVER (ORDER BY rs.seller_id) as merchant_id,
    rs.seller_id as business_name,
    'ecommerce' as category,
    'Brazil' as country
FROM (
    -- Get unique sellers
    SELECT DISTINCT seller_id
    FROM raw_sellers
) rs;


--TRANSACTIONS
INSERT INTO transactions (customer_id, merchant_id, amount, status, transaction_timestamp)
SELECT 
    
    DENSE_RANK() OVER (ORDER BY ro.customer_id) as customer_id,
    DENSE_RANK() OVER (ORDER BY roi.seller_id) as merchant_id,
    
    roi.price as amount,
    
    ro.order_status as status,
    
    ro.order_purchase_timestamp as transaction_timestamp
    
FROM raw_orders ro

INNER JOIN raw_order_items roi ON ro.order_id = roi.order_id

LEFT JOIN raw_order_payments rop ON ro.order_id = rop.order_id

WHERE rop.payment_sequential = 1 OR rop.payment_sequential IS NULL

ORDER BY ro.order_purchase_timestamp, ro.order_id, roi.order_item_sequence;