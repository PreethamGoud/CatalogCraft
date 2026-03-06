CREATE TABLE sku (
                     sku_id BIGSERIAL PRIMARY KEY,
                     product_id BIGINT NOT NULL,
                     sku_code VARCHAR(100) UNIQUE NOT NULL,
                     base_price DECIMAL(10,2) NOT NULL,
                     status VARCHAR(20) DEFAULT 'ACTIVE',
                     created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

                     CONSTRAINT fk_sku_product
                         FOREIGN KEY (product_id)
                             REFERENCES product(product_id)
                             ON DELETE CASCADE
);

CREATE INDEX idx_sku_product
    ON sku(product_id);