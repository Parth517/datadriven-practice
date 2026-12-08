CREATE TABLE sellers (
    seller_id UUID,
    seller_name TEXT,
    date_of_joining DATE,
    seller_rating INT,
    PRIMARY KEY (seller_id)
);

CREATE TABLE listing (
    listing_id UUID,
    listing_name VARCHAR,
    listed_at TIMESTAMP,
    status_id INT,
    seller_id UUID,
    PRIMARY KEY (listing_id)
);

CREATE TABLE listing_status (
    status_id INT,
    status_name VARCHAR,
    PRIMARY KEY (status_id)
);

CREATE TABLE sales_line (
    sale_id UUID,
    listing_id UUID,
    transaction_time TIMESTAMP,
    total_amount BIGINT,
    product_id UUID,
    units_sold INT,
    PRIMARY KEY (sale_id)
);

CREATE TABLE products (
    product_id UUID,
    seller_id UUID,
    listing_id TEXT,  /* no type on the canvas */
    product_name VARCHAR,
    stock INT,
    PRIMARY KEY (product_id)
);

ALTER TABLE listing
    ADD FOREIGN KEY (status_id) REFERENCES listing_status (status_id);

ALTER TABLE products
    ADD FOREIGN KEY (seller_id) REFERENCES sellers (seller_id);

ALTER TABLE products
    ADD FOREIGN KEY (listing_id) REFERENCES listing (listing_id);

ALTER TABLE sales_line
    ADD FOREIGN KEY (product_id) REFERENCES products (product_id);

ALTER TABLE listing
    ADD FOREIGN KEY (seller_id) REFERENCES sellers (seller_id);
