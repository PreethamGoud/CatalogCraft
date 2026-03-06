CREATE TABLE sku_option_value (
                                  sku_id BIGINT NOT NULL,
                                  option_value_id BIGINT NOT NULL,

                                  PRIMARY KEY (sku_id, option_value_id),

                                  CONSTRAINT fk_sku_option_sku
                                      FOREIGN KEY (sku_id)
                                          REFERENCES sku(sku_id)
                                          ON DELETE CASCADE,

                                  CONSTRAINT fk_sku_option_value
                                      FOREIGN KEY (option_value_id)
                                          REFERENCES product_option_value(option_value_id)
                                          ON DELETE CASCADE
);

CREATE INDEX idx_sku_option_value
    ON sku_option_value(option_value_id);