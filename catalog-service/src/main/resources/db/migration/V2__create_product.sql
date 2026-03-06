CREATE TABLE product (
                         product_id BIGSERIAL PRIMARY KEY,
                         name VARCHAR(255) NOT NULL,
                         description TEXT,
                         category_id BIGINT NOT NULL,
                         status VARCHAR(20) DEFAULT 'DRAFT',
                         created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

                         CONSTRAINT fk_product_category
                             FOREIGN KEY (category_id)
                                 REFERENCES category(category_id)
                                 ON DELETE RESTRICT
);

CREATE INDEX idx_product_category
    ON product(category_id);