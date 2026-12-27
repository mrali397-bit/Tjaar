-- Tjaar / orders

CREATE TABLE DeliveryShift (
    shift_id INT NOT NULL,
    warehouse_id INT NOT NULL,
    staff_id INT NOT NULL,
    starts_at DATETIME NOT NULL,
    ends_at DATETIME NOT NULL,
    status VARCHAR(32) NOT NULL,
    PRIMARY KEY (shift_id),
    FOREIGN KEY (warehouse_id) REFERENCES Warehouse (warehouse_id),
    FOREIGN KEY (staff_id) REFERENCES StaffProfile (staff_id),
    CHECK (status IN ('scheduled', 'active', 'completed', 'cancelled')),
    CHECK (ends_at > starts_at)
) ENGINE=InnoDB;

CREATE TABLE SalesOrder (
    order_id INT NOT NULL,
    checkout_id INT NOT NULL,
    account_id INT NOT NULL,
    tracking_number VARCHAR(60) NOT NULL,
    delivery_total DECIMAL(12,2) NOT NULL,
    order_status VARCHAR(32) NOT NULL,
    placed_at DATETIME NOT NULL,
    PRIMARY KEY (order_id),
    UNIQUE (tracking_number),
    UNIQUE (checkout_id),
    FOREIGN KEY (checkout_id) REFERENCES Checkout (checkout_id),
    FOREIGN KEY (account_id) REFERENCES Account (account_id),
    CHECK (delivery_total >= 0),
    CHECK (order_status IN ('placed', 'processing', 'shipped', 'delivered', 'partial', 'cancelled'))
) ENGINE=InnoDB;

CREATE TABLE DeliveryDetails (
    delivery_id INT NOT NULL,
    order_id INT NOT NULL,
    policy_id INT NOT NULL,
    recipient_name VARCHAR(120) NOT NULL,
    contact_email VARCHAR(254) NOT NULL,
    contact_mobile VARCHAR(24) NOT NULL,
    delivery_address VARCHAR(255) NOT NULL,
    latitude DECIMAL(9,6) NOT NULL,
    longitude DECIMAL(9,6) NOT NULL,
    delivery_instructions VARCHAR(255) NULL,
    PRIMARY KEY (delivery_id),
    UNIQUE (order_id),
    FOREIGN KEY (order_id) REFERENCES SalesOrder (order_id),
    FOREIGN KEY (policy_id) REFERENCES DeliveryPolicy (policy_id),
    CHECK (latitude BETWEEN -90 AND 90),
    CHECK (longitude BETWEEN -180 AND 180)
) ENGINE=InnoDB;

CREATE TABLE OrderItem (
    order_item_id INT NOT NULL,
    order_id INT NOT NULL,
    item_id INT NOT NULL,
    product_name_snapshot VARCHAR(100) NOT NULL,
    ordered_quantity INT NOT NULL,
    unit_price_snapshot DECIMAL(12,2) NOT NULL,
    allocated_discount DECIMAL(12,2) NOT NULL,
    PRIMARY KEY (order_item_id),
    FOREIGN KEY (order_id) REFERENCES SalesOrder (order_id),
    FOREIGN KEY (item_id) REFERENCES SellableItem (item_id),
    CHECK (unit_price_snapshot >= 0),
    CHECK (allocated_discount >= 0),
    CHECK (ordered_quantity > 0),
    CHECK (allocated_discount <= ordered_quantity * unit_price_snapshot)
) ENGINE=InnoDB;

CREATE TABLE OrderVariant (
    order_item_id INT NOT NULL,
    attribute_name VARCHAR(100) NOT NULL,
    attribute_value VARCHAR(255) NOT NULL,
    PRIMARY KEY (order_item_id, attribute_name),
    FOREIGN KEY (order_item_id) REFERENCES OrderItem (order_item_id)
) ENGINE=InnoDB;

CREATE TABLE Shipment (
    shipment_id INT NOT NULL,
    order_id INT NOT NULL,
    slot_reservation_id INT NOT NULL,
    tracking_number VARCHAR(60) NOT NULL,
    shipment_status VARCHAR(32) NOT NULL,
    allocated_delivery_fee DECIMAL(12,2) NOT NULL,
    estimated_delivery_at DATETIME NOT NULL,
    dispatched_at DATETIME NULL,
    delivered_at DATETIME NULL,
    PRIMARY KEY (shipment_id),
    UNIQUE (tracking_number),
    UNIQUE (slot_reservation_id),
    FOREIGN KEY (order_id) REFERENCES SalesOrder (order_id),
    FOREIGN KEY (slot_reservation_id) REFERENCES SlotReservation (slot_reservation_id),
    CHECK (shipment_status IN ('planned', 'dispatched', 'delivered', 'partial', 'cancelled')),
    CHECK (allocated_delivery_fee >= 0),
    CHECK (delivered_at IS NULL OR (dispatched_at IS NOT NULL AND delivered_at >= dispatched_at))
) ENGINE=InnoDB;

CREATE TABLE ShipmentItem (
    shipment_item_id INT NOT NULL,
    shipment_id INT NOT NULL,
    order_item_id INT NOT NULL,
    reservation_id INT NOT NULL,
    allocated_quantity INT NOT NULL,
    delivered_quantity INT NOT NULL,
    cancelled_quantity INT NOT NULL,
    PRIMARY KEY (shipment_item_id),
    UNIQUE (reservation_id),
    FOREIGN KEY (shipment_id) REFERENCES Shipment (shipment_id),
    FOREIGN KEY (order_item_id) REFERENCES OrderItem (order_item_id),
    FOREIGN KEY (reservation_id) REFERENCES InventoryReservation (reservation_id),
    CHECK (allocated_quantity > 0),
    CHECK (delivered_quantity >= 0 AND cancelled_quantity >= 0),
    CHECK (delivered_quantity + cancelled_quantity <= allocated_quantity)
) ENGINE=InnoDB;

CREATE TABLE DeliveryAssignment (
    assignment_id INT NOT NULL,
    shipment_id INT NOT NULL,
    shift_id INT NOT NULL,
    assignment_status VARCHAR(32) NOT NULL,
    notes VARCHAR(255) NULL,
    assigned_at DATETIME NOT NULL,
    ended_at DATETIME NULL,
    PRIMARY KEY (assignment_id),
    FOREIGN KEY (shipment_id) REFERENCES Shipment (shipment_id),
    FOREIGN KEY (shift_id) REFERENCES DeliveryShift (shift_id),
    CHECK (assignment_status IN ('active', 'completed', 'reassigned', 'cancelled')),
    CHECK (ended_at >= assigned_at),
    CHECK ((assignment_status = 'active') = (ended_at IS NULL))
) ENGINE=InnoDB;

-- Closed assignments remain in the history when another driver takes over.
CREATE UNIQUE INDEX ux_one_active_driver ON DeliveryAssignment
    ((CASE WHEN assignment_status = 'active' THEN shipment_id END));

CREATE TABLE OrderStatusHistory (
    history_id INT NOT NULL,
    order_id INT NOT NULL,
    previous_status VARCHAR(32) NULL,
    new_status VARCHAR(32) NOT NULL,
    changed_by INT NULL,
    reason VARCHAR(255) NOT NULL,
    changed_at DATETIME NOT NULL,
    PRIMARY KEY (history_id),
    FOREIGN KEY (order_id) REFERENCES SalesOrder (order_id),
    FOREIGN KEY (changed_by) REFERENCES Account (account_id),
    CHECK (new_status <> previous_status)
) ENGINE=InnoDB;

CREATE TABLE ShipmentStatusHistory (
    history_id INT NOT NULL,
    shipment_id INT NOT NULL,
    previous_status VARCHAR(32) NULL,
    new_status VARCHAR(32) NOT NULL,
    changed_by INT NULL,
    reason VARCHAR(255) NOT NULL,
    changed_at DATETIME NOT NULL,
    PRIMARY KEY (history_id),
    FOREIGN KEY (shipment_id) REFERENCES Shipment (shipment_id),
    FOREIGN KEY (changed_by) REFERENCES Account (account_id),
    CHECK (new_status <> previous_status)
) ENGINE=InnoDB;

CREATE TABLE AssignmentHistory (
    history_id INT NOT NULL,
    assignment_id INT NOT NULL,
    previous_status VARCHAR(32) NULL,
    new_status VARCHAR(32) NOT NULL,
    reason VARCHAR(255) NOT NULL,
    changed_at DATETIME NOT NULL,
    PRIMARY KEY (history_id),
    FOREIGN KEY (assignment_id) REFERENCES DeliveryAssignment (assignment_id),
    CHECK (new_status <> previous_status)
) ENGINE=InnoDB;
