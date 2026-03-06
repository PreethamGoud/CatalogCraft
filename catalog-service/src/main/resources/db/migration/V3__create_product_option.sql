CREATE TABLE product_option (
                                option_id BIGSERIAL PRIMARY KEY,
                                product_id BIGINT NOT NULL,
                                name VARCHAR(100) NOT NULL,
                                display_order INT DEFAULT 0,

                                CONSTRAINT fk_option_product
                                    FOREIGN KEY (product_id)
                                        REFERENCES product(product_id)
                                        ON DELETE CASCADE
);

CREATE INDEX idx_option_product
    ON product_option(product_id);