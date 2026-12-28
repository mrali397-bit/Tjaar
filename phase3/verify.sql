-- Run in a dedicated session on the supplied fixture. The helper is removed on success.
DROP PROCEDURE IF EXISTS TestPhase3;
DELIMITER $$
CREATE PROCEDURE TestPhase3()
BEGIN
    DECLARE v_error VARCHAR(255);
    DECLARE v_before INT;
    DECLARE v_duplicate BOOLEAN DEFAULT FALSE;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;
    IF NOT EXISTS (SELECT 1 FROM CartValue WHERE cart_id = 12 AND units = 10 AND change_pkr = 400)
       OR NOT EXISTS (SELECT 1 FROM CartValue WHERE cart_id = 3 AND change_pkr = 80)
       OR NOT EXISTS (SELECT 1 FROM CommittedStock WHERE checkout_id = 12
                      HAVING COUNT(DISTINCT warehouse_id) = 2 AND SUM(units) = 10 AND MIN(units) = 4)
       OR NOT EXISTS (SELECT 1 FROM ConfirmedRoutes WHERE checkout_id = 12 AND zone_id = 12
                      HAVING COUNT(DISTINCT slot_id) = 2 AND SUM(booked) = 2)
       OR NOT EXISTS (SELECT 1 FROM OrderFulfilment WHERE order_id = 12 AND shipments = 2
                      AND delivered_units = 10 AND shipment_fees = delivery_total AND unfulfilled_units = 0)
       OR NOT EXISTS (SELECT 1 FROM OrderSettlement WHERE order_id = 12 AND grand_total = 4160
                      AND paid = 4160 AND credited = 0)
       OR NOT EXISTS (SELECT 1 FROM OrderSettlement WHERE order_id = 3 AND credited = 1200)
       OR NOT EXISTS (SELECT 1 FROM OrderSettlement WHERE order_id = 11 AND credited = 590 AND retained = 1890)
       OR NOT EXISTS (SELECT 1 FROM OrderSettlement WHERE order_id = 8 AND paid = 3780)
    THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Unexpected checkout, split or settlement';
    END IF;

    SET v_error = NULL;
    BEGIN
        DECLARE CONTINUE HANDLER FOR SQLSTATE '45000'
            GET DIAGNOSTICS CONDITION 1 v_error = MESSAGE_TEXT;
        UPDATE CartItem SET price_at_added = 450 WHERE cart_item_id = 12;
    END;
    IF NOT (v_error <=> 'Cart origin and added price are fixed') THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Failed test - cart price';
    END IF;

    SET v_error = NULL;
    BEGIN
        DECLARE CONTINUE HANDLER FOR SQLSTATE '45000'
            GET DIAGNOSTICS CONDITION 1 v_error = MESSAGE_TEXT;
        UPDATE CartItem SET quantity = 11 WHERE cart_item_id = 12;
    END;
    IF NOT (v_error <=> 'Only open carts allow quantity edits') THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Failed test - converted cart';
    END IF;

    UPDATE InventoryBatch SET status = 'quarantined' WHERE batch_id = 12;
    SET v_error = NULL;
    BEGIN
        DECLARE CONTINUE HANDLER FOR SQLSTATE '45000'
            GET DIAGNOSTICS CONDITION 1 v_error = MESSAGE_TEXT;
        UPDATE InventoryBatch SET reserved_quantity = 1 WHERE batch_id = 12;
    END;
    IF NOT (v_error <=> 'Cannot add holds to unavailable stock') THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Failed test - quarantined batch';
    END IF;

    -- Simulate a second seat on the fixture so a positive capacity can still be too small.
    UPDATE SlotReservation SET reserved_capacity = 2 WHERE slot_reservation_id = 12;
    SET v_error = NULL;
    BEGIN
        DECLARE CONTINUE HANDLER FOR SQLSTATE '45000'
            GET DIAGNOSTICS CONDITION 1 v_error = MESSAGE_TEXT;
        UPDATE DeliverySlot SET maximum_capacity = 1 WHERE slot_id = 12;
    END;
    IF NOT (v_error <=> 'Capacity below existing bookings') THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Failed test - booked capacity';
    END IF;

    SET v_error = NULL;
    BEGIN
        DECLARE CONTINUE HANDLER FOR SQLSTATE '45000'
            GET DIAGNOSTICS CONDITION 1 v_error = MESSAGE_TEXT;
        UPDATE ShipmentItem SET allocated_quantity = allocated_quantity + 1 WHERE shipment_item_id = 12;
    END;
    IF NOT (v_error <=> 'Allocated units exceed the ordered quantity') THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Failed test - excess allocation';
    END IF;

    SET v_error = NULL;
    BEGIN
        DECLARE CONTINUE HANDLER FOR SQLSTATE '45000'
            GET DIAGNOSTICS CONDITION 1 v_error = MESSAGE_TEXT;
        INSERT INTO Refund (refund_id, refund_reference, payment_id, return_id, refund_amount,
                            delivery_fee_refund, refund_reason, refund_status, requested_at)
        VALUES (91001, 'CHECK-91001', 3, 1, 50, 0, 'Wrong order test', 'pending', NOW());
    END;
    IF NOT (v_error <=> 'Return and payment belong to different orders') THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Failed test - refund ownership';
    END IF;

    SET v_error = NULL;
    BEGIN
        DECLARE CONTINUE HANDLER FOR SQLSTATE '45000'
            GET DIAGNOSTICS CONDITION 1 v_error = MESSAGE_TEXT;
        UPDATE Refund SET return_id = NULL WHERE refund_id = 3;
    END;
    IF NOT (v_error <=> 'Refund links cannot be reassigned') THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Failed test - refund reassignment';
    END IF;

    -- Exercise the allowed boundary too. Discard every simulated change.
    UPDATE DeliverySlot SET maximum_capacity = 2 WHERE slot_id = 12;
    ROLLBACK;
    IF NOT EXISTS (SELECT 1 FROM DeliverySlot WHERE slot_id = 12 AND maximum_capacity = 22)
       OR NOT EXISTS (SELECT 1 FROM SlotReservation WHERE slot_reservation_id = 12 AND reserved_capacity = 1)
    THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Fixture was not restored';
    END IF;

    -- Collision on the second write must undo the first. Check the fixture first.
    IF NOT EXISTS (SELECT 1 FROM InventoryMovement WHERE movement_id = 120) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Missing duplicate-key fixture';
    END IF;
    SELECT physical_quantity INTO v_before FROM InventoryBatch WHERE batch_id = 12;
    BEGIN
        DECLARE CONTINUE HANDLER FOR 1062 SET v_duplicate = TRUE;
        CALL AdjustStock(12, 1, 120, 'Duplicate event test');
    END;
    IF NOT v_duplicate OR NOT EXISTS (
        SELECT 1 FROM InventoryBatch WHERE batch_id = 12 AND physical_quantity = v_before
    ) THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Failed adjustment did not roll back';
    END IF;
    SELECT 'PASS' AS phase3, 9 AS result_checks, 7 AS rejected_writes,
           'PASS' AS capacity_boundary, 'PASS' AS stock_rollback;
END$$
DELIMITER ;
CALL TestPhase3();
DROP PROCEDURE TestPhase3;
