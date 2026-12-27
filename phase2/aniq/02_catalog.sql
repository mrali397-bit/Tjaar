-- Tjaar / catalog

CREATE TABLE Product (
    product_id INT NOT NULL,
    category_id INT NOT NULL,
    name VARCHAR(100) NOT NULL,
    brand VARCHAR(100) NOT NULL,
    description TEXT NOT NULL,
    is_listed BOOLEAN NOT NULL,
    requires_expiry_tracking BOOLEAN NOT NULL,
    PRIMARY KEY (product_id),
    FOREIGN KEY (category_id) REFERENCES Category (category_id),
    CHECK (is_listed IN (0, 1)),
    CHECK (requires_expiry_tracking IN (0, 1))
) ENGINE=InnoDB;

CREATE TABLE SellableItem (
    item_id INT NOT NULL,
    product_id INT NOT NULL,
    sku VARCHAR(50) NOT NULL,
    current_price DECIMAL(12,2) NOT NULL,
    is_sellable BOOLEAN NOT NULL,
    PRIMARY KEY (item_id),
    UNIQUE (sku),
    FOREIGN KEY (product_id) REFERENCES Product (product_id),
    CHECK (current_price >= 0),
    CHECK (is_sellable IN (0, 1)),
    CHECK (CHAR_LENGTH(TRIM(sku)) > 0)
) ENGINE=InnoDB;

CREATE TABLE ItemVariantAttribute (
    item_id INT NOT NULL,
    attribute_name VARCHAR(100) NOT NULL,
    attribute_value VARCHAR(255) NOT NULL,
    PRIMARY KEY (item_id, attribute_name),
    FOREIGN KEY (item_id) REFERENCES SellableItem (item_id)
) ENGINE=InnoDB;

CREATE TABLE ProductImage (
    image_id INT NOT NULL,
    product_id INT NOT NULL,
    image_reference VARCHAR(500) NOT NULL,
    display_order INT NOT NULL,
    is_primary BOOLEAN NOT NULL,
    PRIMARY KEY (image_id),
    FOREIGN KEY (product_id) REFERENCES Product (product_id),
    CHECK (is_primary IN (0, 1)),
    CHECK (display_order >= 0)
) ENGINE=InnoDB;

-- Secondary images may repeat. Only one cover is allowed per product.
CREATE UNIQUE INDEX ux_product_cover ON ProductImage
    ((CASE WHEN is_primary = 1 THEN product_id END));

CREATE TABLE PriceHistory (
    price_record_id INT NOT NULL,
    item_id INT NOT NULL,
    staff_id INT NOT NULL,
    previous_price DECIMAL(12,2) NOT NULL,
    new_price DECIMAL(12,2) NOT NULL,
    change_reason VARCHAR(255) NOT NULL,
    effective_at DATETIME NOT NULL,
    PRIMARY KEY (price_record_id),
    FOREIGN KEY (item_id) REFERENCES SellableItem (item_id),
    FOREIGN KEY (staff_id) REFERENCES StaffProfile (staff_id),
    CHECK (previous_price >= 0),
    CHECK (new_price >= 0),
    CHECK (previous_price <> new_price)
) ENGINE=InnoDB;
