-- Tjaar / cart lines

CREATE TABLE CartItem (
    cart_item_id INT NOT NULL,
    cart_id INT NOT NULL,
    item_id INT NOT NULL,
    quantity INT NOT NULL,
    price_at_added DECIMAL(12,2) NOT NULL,
    added_at DATETIME NOT NULL,
    PRIMARY KEY (cart_item_id),
    UNIQUE (cart_id, item_id),
    FOREIGN KEY (cart_id) REFERENCES ShoppingCart (cart_id),
    FOREIGN KEY (item_id) REFERENCES SellableItem (item_id),
    CHECK (price_at_added >= 0),
    CHECK (quantity > 0)
) ENGINE=InnoDB;

CREATE TABLE WishlistItem (
    wishlist_item_id INT NOT NULL,
    wishlist_id INT NOT NULL,
    product_id INT NOT NULL,
    added_at DATETIME NOT NULL,
    PRIMARY KEY (wishlist_item_id),
    UNIQUE (wishlist_id, product_id),
    FOREIGN KEY (wishlist_id) REFERENCES Wishlist (wishlist_id),
    FOREIGN KEY (product_id) REFERENCES Product (product_id)
) ENGINE=InnoDB;
