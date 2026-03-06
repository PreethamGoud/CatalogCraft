CREATE TABLE category (
                          category_id BIGSERIAL PRIMARY KEY,
                          name VARCHAR(255) NOT NULL,
                          parent_id BIGINT,
                          created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

                          CONSTRAINT fk_category_parent
                              FOREIGN KEY (parent_id)
                                  REFERENCES category(category_id)
                                  ON DELETE SET NULL
);

CREATE INDEX idx_category_parent
    ON category(parent_id);