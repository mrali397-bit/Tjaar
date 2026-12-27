-- Tjaar / inventory

CREATE TABLE WarehouseInventory (
    inventory_id INT NOT NULL,
    warehouse_id INT NOT NULL,
    item_id INT NOT NULL,
    reorder_level INT NOT NULL,
    PRIMARY KEY (inventory_id),
    UNIQUE (warehouse_id, item_id),
    FOREIGN KEY (warehouse_id) REFERENCES Warehouse (warehouse_id),
    FOREIGN KEY (item_id) REFERENCES SellableItem (item_id),
    CHECK (reorder_level >= 0)
) ENGINE=InnoDB;

CREATE TABLE InventoryBatch (
    batch_id INT NOT NULL,
    inventory_id INT NOT NULL,
    batch_number VARCHAR(50) NOT NULL,
    manufacture_date DATE NOT NULL,
    expiration_date DATE NULL,
    physical_quantity INT NOT NULL,
    reserved_quantity INT NOT NULL,
    status VARCHAR(32) NOT NULL,
    received_at DATETIME NOT NULL,
    PRIMARY KEY (batch_id),
    UNIQUE (inventory_id, batch_number),
    FOREIGN KEY (inventory_id) REFERENCES WarehouseInventory (inventory_id),
    CHECK (status IN ('available', 'quarantined', 'expired', 'depleted')),
    CHECK (expiration_date > manufacture_date),
    CHECK (manufacture_date <= DATE(received_at)),
    CHECK (reserved_quantity BETWEEN 0 AND physical_quantity)
) ENGINE=InnoDB;

CREATE TABLE InventoryReservation (
    reservation_id INT NOT NULL,
    batch_id INT NOT NULL,
    checkout_id INT NOT NULL,
    cart_item_id INT NOT NULL,
    reserved_quantity INT NOT NULL,
    status VARCHAR(32) NOT NULL,
    reserved_at DATETIME NOT NULL,
    expires_at DATETIME NULL,
    finalized_at DATETIME NULL,
    PRIMARY KEY (reservation_id),
    UNIQUE (checkout_id, batch_id),
    FOREIGN KEY (batch_id) REFERENCES InventoryBatch (batch_id),
    FOREIGN KEY (checkout_id) REFERENCES Checkout (checkout_id),
    FOREIGN KEY (cart_item_id) REFERENCES CartItem (cart_item_id),
    CHECK (status IN ('held', 'committed', 'released', 'expired')),
    CHECK (reserved_quantity > 0),
    CHECK (expires_at > reserved_at),
    CHECK (finalized_at >= reserved_at),
    CHECK (status <> 'held' OR (expires_at IS NOT NULL AND finalized_at IS NULL))
) ENGINE=InnoDB;

CREATE TABLE InventoryMovement (
    movement_id INT NOT NULL,
    batch_id INT NOT NULL,
    movement_type VARCHAR(32) NOT NULL,
    physical_quantity_change INT NOT NULL,
    reserved_quantity_change INT NOT NULL,
    reason VARCHAR(255) NOT NULL,
    reference VARCHAR(100) NULL,
    occurred_at DATETIME NOT NULL,
    PRIMARY KEY (movement_id),
    FOREIGN KEY (batch_id) REFERENCES InventoryBatch (batch_id),
    CHECK (movement_type IN ('receipt', 'hold', 'release', 'sale', 'transfer', 'return', 'adjustment', 'discard')),
    CHECK (physical_quantity_change <> 0 OR reserved_quantity_change <> 0)
) ENGINE=InnoDB;

CREATE TABLE StockTransfer (
    transfer_id INT NOT NULL,
    source_warehouse_id INT NOT NULL,
    destination_warehouse_id INT NOT NULL,
    status VARCHAR(32) NOT NULL,
    reason VARCHAR(255) NOT NULL,
    requested_at DATETIME NOT NULL,
    dispatched_at DATETIME NULL,
    received_at DATETIME NULL,
    PRIMARY KEY (transfer_id),
    FOREIGN KEY (source_warehouse_id) REFERENCES Warehouse (warehouse_id),
    FOREIGN KEY (destination_warehouse_id) REFERENCES Warehouse (warehouse_id),
    CHECK (status IN ('requested', 'dispatched', 'received', 'cancelled')),
    CHECK (source_warehouse_id <> destination_warehouse_id),
    CHECK (dispatched_at >= requested_at),
    CHECK (received_at IS NULL OR (dispatched_at IS NOT NULL AND received_at >= dispatched_at))
) ENGINE=InnoDB;

CREATE TABLE StockTransferItem (
    transfer_item_id INT NOT NULL,
    transfer_id INT NOT NULL,
    batch_id INT NOT NULL,
    requested_quantity INT NOT NULL,
    dispatched_quantity INT NOT NULL,
    received_quantity INT NOT NULL,
    PRIMARY KEY (transfer_item_id),
    UNIQUE (transfer_id, batch_id),
    FOREIGN KEY (transfer_id) REFERENCES StockTransfer (transfer_id),
    FOREIGN KEY (batch_id) REFERENCES InventoryBatch (batch_id),
    CHECK (requested_quantity > 0),
    CHECK (received_quantity BETWEEN 0 AND dispatched_quantity),
    CHECK (dispatched_quantity <= requested_quantity)
) ENGINE=InnoDB;
