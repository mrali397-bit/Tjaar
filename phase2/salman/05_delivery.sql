-- Tjaar / delivery

CREATE TABLE Warehouse (
    warehouse_id INT NOT NULL,
    name VARCHAR(120) NOT NULL,
    address VARCHAR(255) NOT NULL,
    latitude DECIMAL(9,6) NOT NULL,
    longitude DECIMAL(9,6) NOT NULL,
    operating_status VARCHAR(32) NOT NULL,
    PRIMARY KEY (warehouse_id),
    CHECK (latitude BETWEEN -90 AND 90),
    CHECK (longitude BETWEEN -180 AND 180),
    CHECK (operating_status IN ('open', 'closed', 'maintenance'))
) ENGINE=InnoDB;

CREATE TABLE DeliveryZone (
    zone_id INT NOT NULL,
    name VARCHAR(100) NOT NULL,
    geographic_boundary POLYGON NOT NULL,
    priority INT NOT NULL,
    is_active BOOLEAN NOT NULL,
    PRIMARY KEY (zone_id),
    CHECK (is_active IN (0, 1)),
    CHECK (priority > 0)
) ENGINE=InnoDB;

CREATE TABLE WarehouseCoverage (
    coverage_id INT NOT NULL,
    warehouse_id INT NOT NULL,
    zone_id INT NOT NULL,
    service_priority INT NOT NULL,
    is_active BOOLEAN NOT NULL,
    PRIMARY KEY (coverage_id),
    UNIQUE (warehouse_id, zone_id),
    FOREIGN KEY (warehouse_id) REFERENCES Warehouse (warehouse_id),
    FOREIGN KEY (zone_id) REFERENCES DeliveryZone (zone_id),
    CHECK (is_active IN (0, 1)),
    CHECK (service_priority > 0)
) ENGINE=InnoDB;

CREATE TABLE DeliveryPolicy (
    policy_id INT NOT NULL,
    zone_id INT NOT NULL,
    delivery_fee DECIMAL(12,2) NOT NULL,
    minimum_order_value DECIMAL(12,2) NOT NULL,
    estimated_delivery_minutes INT NOT NULL,
    effective_from DATETIME NOT NULL,
    effective_until DATETIME NULL,
    PRIMARY KEY (policy_id),
    UNIQUE (zone_id, effective_from),
    FOREIGN KEY (zone_id) REFERENCES DeliveryZone (zone_id),
    CHECK (delivery_fee >= 0),
    CHECK (minimum_order_value >= 0),
    CHECK (estimated_delivery_minutes > 0),
    CHECK (effective_until > effective_from)
) ENGINE=InnoDB;

CREATE TABLE ZoneRestriction (
    restriction_id INT NOT NULL,
    zone_id INT NOT NULL,
    restriction_type VARCHAR(60) NOT NULL,
    reason VARCHAR(255) NOT NULL,
    starts_at DATETIME NOT NULL,
    ends_at DATETIME NULL,
    PRIMARY KEY (restriction_id),
    FOREIGN KEY (zone_id) REFERENCES DeliveryZone (zone_id),
    CHECK (ends_at > starts_at)
) ENGINE=InnoDB;

CREATE TABLE RegionalProductRestriction (
    restriction_id INT NOT NULL,
    zone_id INT NOT NULL,
    product_id INT NOT NULL,
    reason VARCHAR(255) NOT NULL,
    starts_at DATETIME NOT NULL,
    ends_at DATETIME NULL,
    PRIMARY KEY (restriction_id),
    FOREIGN KEY (zone_id) REFERENCES DeliveryZone (zone_id),
    FOREIGN KEY (product_id) REFERENCES Product (product_id),
    CHECK (ends_at > starts_at)
) ENGINE=InnoDB;

CREATE TABLE ZoneSelectionRecord (
    selection_id INT NOT NULL,
    checkout_id INT NOT NULL,
    policy_id INT NULL,
    latitude DECIMAL(9,6) NOT NULL,
    longitude DECIMAL(9,6) NOT NULL,
    selection_result VARCHAR(32) NOT NULL,
    selection_reason VARCHAR(255) NOT NULL,
    evaluated_at DATETIME NOT NULL,
    PRIMARY KEY (selection_id),
    FOREIGN KEY (checkout_id) REFERENCES Checkout (checkout_id),
    FOREIGN KEY (policy_id) REFERENCES DeliveryPolicy (policy_id),
    CHECK (latitude BETWEEN -90 AND 90),
    CHECK (longitude BETWEEN -180 AND 180),
    CHECK (selection_result IN ('selected', 'rejected')),
    CHECK ((selection_result = 'selected') = (policy_id IS NOT NULL))
) ENGINE=InnoDB;

CREATE TABLE ZoneCandidate (
    selection_id INT NOT NULL,
    zone_id INT NOT NULL,
    priority_at_check INT NOT NULL,
    PRIMARY KEY (selection_id, zone_id),
    FOREIGN KEY (selection_id) REFERENCES ZoneSelectionRecord (selection_id),
    FOREIGN KEY (zone_id) REFERENCES DeliveryZone (zone_id),
    CHECK (priority_at_check > 0)
) ENGINE=InnoDB;

CREATE TABLE DeliverySlot (
    slot_id INT NOT NULL,
    coverage_id INT NOT NULL,
    starts_at DATETIME NOT NULL,
    ends_at DATETIME NOT NULL,
    maximum_capacity INT NOT NULL,
    status VARCHAR(32) NOT NULL,
    PRIMARY KEY (slot_id),
    UNIQUE (coverage_id, starts_at),
    FOREIGN KEY (coverage_id) REFERENCES WarehouseCoverage (coverage_id),
    CHECK (status IN ('open', 'closed', 'cancelled')),
    CHECK (ends_at > starts_at),
    CHECK (maximum_capacity > 0)
) ENGINE=InnoDB;

CREATE TABLE SlotReservation (
    slot_reservation_id INT NOT NULL,
    slot_id INT NOT NULL,
    checkout_id INT NOT NULL,
    reserved_capacity INT NOT NULL,
    status VARCHAR(32) NOT NULL,
    reserved_at DATETIME NOT NULL,
    expires_at DATETIME NOT NULL,
    confirmed_at DATETIME NULL,
    PRIMARY KEY (slot_reservation_id),
    FOREIGN KEY (slot_id) REFERENCES DeliverySlot (slot_id),
    FOREIGN KEY (checkout_id) REFERENCES Checkout (checkout_id),
    CHECK (status IN ('held', 'confirmed', 'released', 'expired')),
    CHECK (reserved_capacity > 0),
    CHECK (expires_at > reserved_at),
    CHECK (confirmed_at BETWEEN reserved_at AND expires_at),
    CHECK (status <> 'confirmed' OR confirmed_at IS NOT NULL)
) ENGINE=InnoDB;

CREATE TABLE SlotCapacityHistory (
    capacity_record_id INT NOT NULL,
    slot_id INT NOT NULL,
    previous_capacity INT NOT NULL,
    new_capacity INT NOT NULL,
    reason VARCHAR(255) NOT NULL,
    changed_at DATETIME NOT NULL,
    PRIMARY KEY (capacity_record_id),
    FOREIGN KEY (slot_id) REFERENCES DeliverySlot (slot_id),
    CHECK (previous_capacity > 0 AND new_capacity > 0 AND previous_capacity <> new_capacity)
) ENGINE=InnoDB;
