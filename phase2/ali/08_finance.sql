-- Tjaar / finance

CREATE TABLE Payment (
    payment_id INT NOT NULL,
    order_id INT NOT NULL,
    payment_method VARCHAR(32) NOT NULL,
    requested_amount DECIMAL(12,2) NOT NULL,
    payment_status VARCHAR(32) NOT NULL,
    receipt_reference VARCHAR(80) NULL,
    created_at DATETIME NOT NULL,
    PRIMARY KEY (payment_id),
    FOREIGN KEY (order_id) REFERENCES SalesOrder (order_id),
    CHECK (payment_method IN ('card', 'cod', 'wallet', 'bank')),
    CHECK (payment_status IN ('pending', 'paid', 'failed')),
    CHECK (requested_amount > 0)
) ENGINE=InnoDB;

CREATE TABLE PaymentTransaction (
    transaction_id INT NOT NULL,
    transaction_reference VARCHAR(80) NOT NULL,
    payment_id INT NOT NULL,
    transaction_type VARCHAR(32) NOT NULL,
    amount DECIMAL(12,2) NOT NULL,
    result VARCHAR(32) NOT NULL,
    occurred_at DATETIME NOT NULL,
    PRIMARY KEY (transaction_id),
    UNIQUE (transaction_reference),
    FOREIGN KEY (payment_id) REFERENCES Payment (payment_id),
    CHECK (transaction_type IN ('charge', 'capture', 'collection')),
    CHECK (result IN ('success', 'pending', 'failed')),
    CHECK (amount > 0)
) ENGINE=InnoDB;

CREATE TABLE ReturnRequest (
    return_id INT NOT NULL,
    return_reference VARCHAR(80) NOT NULL,
    order_id INT NOT NULL,
    return_status VARCHAR(32) NOT NULL,
    reason VARCHAR(255) NOT NULL,
    requested_at DATETIME NOT NULL,
    resolved_at DATETIME NULL,
    PRIMARY KEY (return_id),
    UNIQUE (return_reference),
    FOREIGN KEY (order_id) REFERENCES SalesOrder (order_id),
    CHECK (return_status IN ('requested', 'inspected', 'approved', 'rejected')),
    CHECK (resolved_at >= requested_at)
) ENGINE=InnoDB;

CREATE TABLE ReturnItem (
    return_item_id INT NOT NULL,
    return_id INT NOT NULL,
    shipment_item_id INT NOT NULL,
    requested_quantity INT NOT NULL,
    accepted_quantity INT NOT NULL,
    item_condition VARCHAR(80) NULL,
    reason VARCHAR(255) NOT NULL,
    restock_decision VARCHAR(32) NOT NULL,
    PRIMARY KEY (return_item_id),
    FOREIGN KEY (return_id) REFERENCES ReturnRequest (return_id),
    FOREIGN KEY (shipment_item_id) REFERENCES ShipmentItem (shipment_item_id),
    CHECK (restock_decision IN ('pending', 'restock', 'discard', 'quarantine')),
    CHECK (requested_quantity > 0),
    CHECK (accepted_quantity BETWEEN 0 AND requested_quantity)
) ENGINE=InnoDB;

CREATE TABLE ReturnStatusHistory (
    history_id INT NOT NULL,
    return_id INT NOT NULL,
    previous_status VARCHAR(32) NULL,
    new_status VARCHAR(32) NOT NULL,
    reason VARCHAR(255) NOT NULL,
    changed_at DATETIME NOT NULL,
    PRIMARY KEY (history_id),
    FOREIGN KEY (return_id) REFERENCES ReturnRequest (return_id),
    CHECK (new_status <> previous_status)
) ENGINE=InnoDB;

CREATE TABLE Refund (
    refund_id INT NOT NULL,
    refund_reference VARCHAR(80) NOT NULL,
    payment_id INT NOT NULL,
    return_id INT NULL,
    refund_amount DECIMAL(12,2) NOT NULL,
    delivery_fee_refund DECIMAL(12,2) NOT NULL,
    refund_reason VARCHAR(255) NOT NULL,
    refund_status VARCHAR(32) NOT NULL,
    requested_at DATETIME NOT NULL,
    completed_at DATETIME NULL,
    PRIMARY KEY (refund_id),
    UNIQUE (refund_reference),
    FOREIGN KEY (payment_id) REFERENCES Payment (payment_id),
    FOREIGN KEY (return_id) REFERENCES ReturnRequest (return_id),
    CHECK (delivery_fee_refund >= 0),
    CHECK (refund_status IN ('pending', 'completed', 'failed')),
    CHECK (refund_amount > 0),
    CHECK (delivery_fee_refund <= refund_amount),
    CHECK (completed_at >= requested_at),
    CHECK ((refund_status = 'completed') = (completed_at IS NOT NULL))
) ENGINE=InnoDB;

CREATE TABLE RefundItem (
    refund_item_id INT NOT NULL,
    refund_id INT NOT NULL,
    order_item_id INT NULL,
    return_item_id INT NULL,
    refunded_quantity INT NOT NULL,
    refund_amount DECIMAL(12,2) NOT NULL,
    reason VARCHAR(255) NOT NULL,
    PRIMARY KEY (refund_item_id),
    FOREIGN KEY (refund_id) REFERENCES Refund (refund_id),
    FOREIGN KEY (order_item_id) REFERENCES OrderItem (order_item_id),
    FOREIGN KEY (return_item_id) REFERENCES ReturnItem (return_item_id),
    CHECK ((order_item_id IS NULL) <> (return_item_id IS NULL)),
    CHECK (refunded_quantity > 0),
    CHECK (refund_amount > 0)
) ENGINE=InnoDB;

CREATE TABLE RefundTransaction (
    transaction_id INT NOT NULL,
    transaction_reference VARCHAR(80) NOT NULL,
    refund_id INT NOT NULL,
    amount DECIMAL(12,2) NOT NULL,
    result VARCHAR(32) NOT NULL,
    occurred_at DATETIME NOT NULL,
    PRIMARY KEY (transaction_id),
    UNIQUE (transaction_reference),
    FOREIGN KEY (refund_id) REFERENCES Refund (refund_id),
    CHECK (result IN ('success', 'pending', 'failed')),
    CHECK (amount > 0)
) ENGINE=InnoDB;

CREATE TABLE RefundStatusHistory (
    history_id INT NOT NULL,
    refund_id INT NOT NULL,
    previous_status VARCHAR(32) NULL,
    new_status VARCHAR(32) NOT NULL,
    reason VARCHAR(255) NOT NULL,
    changed_at DATETIME NOT NULL,
    PRIMARY KEY (history_id),
    FOREIGN KEY (refund_id) REFERENCES Refund (refund_id),
    CHECK (new_status <> previous_status)
) ENGINE=InnoDB;
