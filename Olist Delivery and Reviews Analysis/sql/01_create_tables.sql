-- Creates the olist database and its nine tables.

DROP DATABASE IF EXISTS olist;
CREATE DATABASE olist CHARACTER SET utf8mb4;
USE olist;

CREATE TABLE customers (
    customer_id        CHAR(32) PRIMARY KEY,   -- new for every order
    customer_unique_id CHAR(32) NOT NULL,      -- the actual person
    zip_code_prefix    CHAR(5)  NOT NULL,
    city               VARCHAR(50) NOT NULL,
    state              CHAR(2)  NOT NULL,
    INDEX (customer_unique_id)
);

CREATE TABLE sellers (
    seller_id       CHAR(32) PRIMARY KEY,
    zip_code_prefix CHAR(5)  NOT NULL,
    city            VARCHAR(50) NOT NULL,
    state           CHAR(2)  NOT NULL
);

CREATE TABLE category_translation (
    category_name         VARCHAR(50) PRIMARY KEY,
    category_name_english VARCHAR(50) NOT NULL
);


CREATE TABLE products (
    product_id         CHAR(32) PRIMARY KEY,
    category_name      VARCHAR(50),
    name_length        INT,
    description_length INT,
    photos_qty         INT,
    weight_g           INT,
    length_cm          INT,
    height_cm          INT,
    width_cm           INT
);

CREATE TABLE orders (
    order_id                CHAR(32) PRIMARY KEY,
    customer_id             CHAR(32) NOT NULL,
    order_status            VARCHAR(20) NOT NULL,
    purchased_at            DATETIME NOT NULL,
    approved_at             DATETIME,
    handed_to_carrier_at    DATETIME,
    delivered_at            DATETIME,
    estimated_delivery_date DATE NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers (customer_id)
);

CREATE TABLE order_items (
    order_id          CHAR(32) NOT NULL,
    order_item_id     INT NOT NULL,            
    product_id        CHAR(32) NOT NULL,
    seller_id         CHAR(32) NOT NULL,
    shipping_limit_at DATETIME NOT NULL,       
    price             DECIMAL(10, 2) NOT NULL,
    freight_value     DECIMAL(10, 2) NOT NULL,
    PRIMARY KEY (order_id, order_item_id),
    FOREIGN KEY (order_id)   REFERENCES orders (order_id),
    FOREIGN KEY (product_id) REFERENCES products (product_id),
    FOREIGN KEY (seller_id)  REFERENCES sellers (seller_id)
);

CREATE TABLE order_payments (
    order_id             CHAR(32) NOT NULL,
    payment_sequential   INT NOT NULL,
    payment_type         VARCHAR(20) NOT NULL,
    payment_installments INT NOT NULL,
    payment_value        DECIMAL(10, 2) NOT NULL,
    PRIMARY KEY (order_id, payment_sequential),
    FOREIGN KEY (order_id) REFERENCES orders (order_id)
);

-- review_id repeats in the source, so the key is review and order together.
CREATE TABLE order_reviews (
    review_id       CHAR(32) NOT NULL,
    order_id        CHAR(32) NOT NULL,
    review_score    TINYINT NOT NULL,
    comment_title   VARCHAR(100),
    comment_message TEXT,
    created_at      DATETIME NOT NULL,
    answered_at     DATETIME NOT NULL,
    PRIMARY KEY (review_id, order_id),
    FOREIGN KEY (order_id) REFERENCES orders (order_id)
);

-- Many rows per zip code, including exact duplicates, so there is no key.
CREATE TABLE geolocation (
    zip_code_prefix CHAR(5) NOT NULL,
    latitude        DECIMAL(9, 6) NOT NULL,
    longitude       DECIMAL(9, 6) NOT NULL,
    city            VARCHAR(50) NOT NULL,
    state           CHAR(2) NOT NULL,
    INDEX (zip_code_prefix)
);
