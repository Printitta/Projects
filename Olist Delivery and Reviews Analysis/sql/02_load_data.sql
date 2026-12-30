-- Loads the CSV files from data/ into the tables.

USE olist;
SET GLOBAL local_infile = 1;   -- needs an admin user e.g. root

LOAD DATA LOCAL INFILE 'data/olist_customers_dataset.csv'
INTO TABLE customers
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY ''
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(customer_id, customer_unique_id, zip_code_prefix, city, state);

LOAD DATA LOCAL INFILE 'data/olist_sellers_dataset.csv'
INTO TABLE sellers
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY ''
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(seller_id, zip_code_prefix, city, state);

LOAD DATA LOCAL INFILE 'data/product_category_name_translation.csv'
INTO TABLE category_translation
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY ''
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(category_name, category_name_english);

LOAD DATA LOCAL INFILE 'data/olist_products_dataset.csv'
INTO TABLE products
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY ''
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(product_id, @category_name, @name_length, @description_length, @photos_qty, @weight_g, @length_cm, @height_cm, @width_cm)
SET
    category_name = NULLIF(@category_name, ''),
    name_length = NULLIF(@name_length, ''),
    description_length = NULLIF(@description_length, ''),
    photos_qty = NULLIF(@photos_qty, ''),
    weight_g = NULLIF(@weight_g, ''),
    length_cm = NULLIF(@length_cm, ''),
    height_cm = NULLIF(@height_cm, ''),
    width_cm = NULLIF(@width_cm, '');

LOAD DATA LOCAL INFILE 'data/olist_orders_dataset.csv'
INTO TABLE orders
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY ''
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(order_id, customer_id, order_status, purchased_at, @approved_at, @handed_to_carrier_at, @delivered_at, @estimated_delivery_date)
SET
    approved_at = NULLIF(@approved_at, ''),
    handed_to_carrier_at = NULLIF(@handed_to_carrier_at, ''),
    delivered_at = NULLIF(@delivered_at, ''),
    estimated_delivery_date = DATE(@estimated_delivery_date);

LOAD DATA LOCAL INFILE 'data/olist_order_items_dataset.csv'
INTO TABLE order_items
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY ''
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(order_id, order_item_id, product_id, seller_id, shipping_limit_at, price, freight_value);

LOAD DATA LOCAL INFILE 'data/olist_order_payments_dataset.csv'
INTO TABLE order_payments
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY ''
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(order_id, payment_sequential, payment_type, payment_installments, payment_value);

LOAD DATA LOCAL INFILE 'data/olist_order_reviews_dataset.csv'
INTO TABLE order_reviews
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY ''
LINES TERMINATED BY '\r\n'
IGNORE 1 LINES
(review_id, order_id, review_score, @comment_title, @comment_message, created_at, answered_at)
SET
    comment_title = NULLIF(@comment_title, ''),
    comment_message = NULLIF(@comment_message, '');

LOAD DATA LOCAL INFILE 'data/olist_geolocation_dataset.csv'
INTO TABLE geolocation
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY ''
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(zip_code_prefix, @latitude, @longitude, city, state)
SET
    latitude = ROUND(@latitude, 6),
    longitude = ROUND(@longitude, 6);
