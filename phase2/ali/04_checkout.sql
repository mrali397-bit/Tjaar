-- Tjaar / checkout

CREATE TABLE Checkout (
    checkout_id INT NOT NULL,
    cart_id INT NOT NULL,
    status VARCHAR(32) NOT NULL,
    latitude DECIMAL(9,6) NOT NULL,
    longitude DECIMAL(9,6) NOT NULL,
    quoted_total DECIMAL(12,2) NOT NULL,
    created_at DATETIME NOT NULL,
    expires_at DATETIME NOT NULL,
    PRIMARY KEY (checkout_id),
    FOREIGN KEY (cart_id) REFERENCES ShoppingCart (cart_id),
    CHECK (status IN ('open', 'completed', 'expired', 'cancelled')),
    CHECK (latitude BETWEEN -90 AND 90),
    CHECK (longitude BETWEEN -180 AND 180),
    CHECK (quoted_total >= 0),
    CHECK (expires_at > created_at)
) ENGINE=InnoDB;
