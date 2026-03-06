CREATE TABLE product_option_value (
                                      option_value_id BIGSERIAL PRIMARY KEY,
                                      option_id BIGINT NOT NULL,
                                      value VARCHAR(100) NOT NULL,
                                      price_delta DECIMAL(10,2) DEFAULT 0,
                                      display_order INT DEFAULT 0,

                                      CONSTRAINT fk_option_value_option
                                          FOREIGN KEY (option_id)
                                              REFERENCES product_option(option_id)
                                              ON DELETE CASCADE
);

CREATE INDEX idx_option_value_option
    ON product_option_value(option_id);