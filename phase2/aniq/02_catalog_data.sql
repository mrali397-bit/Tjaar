-- Fictional data for the December checkout examples.

INSERT INTO Product (
    product_id, category_id, name, brand, description, is_listed, requires_expiry_tracking
) VALUES
    (1, 1, 'Black tea', 'Hill Leaf', 'Hill Leaf black tea, 500 g', 1, 1),
    (2, 2, 'Basmati rice', 'Punjab Harvest', 'Punjab Harvest basmati rice, 2 kg', 1, 1),
    (3, 3, 'Cotton shirt', 'Threadline', 'Threadline cotton shirt, M', 1, 0),
    (4, 4, 'Steel bottle', 'Brook', 'Brook steel bottle, 750 ml', 1, 0),
    (5, 5, 'Oat biscuits', 'Baker Lane', 'Baker Lane oat biscuits, 250 g', 1, 1),
    (6, 6, 'Laundry powder', 'Fresh Wash', 'Fresh Wash laundry powder, 1 kg', 1, 0),
    (7, 7, 'Hand wash', 'Bloom', 'Bloom hand wash, 500 ml', 1, 1),
    (8, 8, 'Bath towel', 'Loom', 'Loom bath towel, Navy', 1, 0),
    (9, 9, 'Notebook', 'Paper House', 'Paper House notebook, 200', 1, 0),
    (10, 10, 'Storage box', 'Stack', 'Stack storage box, 10 L', 1, 0),
    (11, 11, 'Sunflower oil', 'Farm Press', 'Farm Press sunflower oil, 1 L', 1, 1),
    (12, 12, 'Red lentils', 'Grain Mill', 'Grain Mill red lentils, 1 kg', 1, 1);

INSERT INTO SellableItem (
    item_id, product_id, sku, current_price, is_sellable
) VALUES
    (1, 1, 'HILL-500G', 730, 1),
    (2, 2, 'PUNJAB-2KG', 880, 1),
    (3, 3, 'THREADLINE-M', 1240, 1),
    (4, 4, 'BROOK-750ML', 1590, 1),
    (5, 5, 'BAKER-250G', 320, 1),
    (6, 6, 'FRESH-1KG', 620, 1),
    (7, 7, 'BLOOM-500ML', 500, 1),
    (8, 8, 'LOOM-NAVY', 990, 1),
    (9, 9, 'PAPER-200', 360, 1),
    (10, 10, 'STACK-10L', 820, 1),
    (11, 11, 'FARM-1L', 650, 1),
    (12, 12, 'GRAIN-1KG', 450, 1),
    (13, 3, 'THREADLINE-L', 1240, 1);

INSERT INTO ItemVariantAttribute (
    item_id, attribute_name, attribute_value
) VALUES
    (1, 'weight', '500 g'),
    (2, 'weight', '2 kg'),
    (3, 'size', 'M'),
    (4, 'volume', '750 ml'),
    (5, 'weight', '250 g'),
    (6, 'weight', '1 kg'),
    (7, 'volume', '500 ml'),
    (8, 'colour', 'Navy'),
    (9, 'pages', '200'),
    (10, 'volume', '10 L'),
    (11, 'volume', '1 L'),
    (12, 'weight', '1 kg'),
    (13, 'size', 'L'),
    (3, 'colour', 'Blue'),
    (13, 'colour', 'Blue');

INSERT INTO ProductImage (
    image_id, product_id, image_reference, display_order, is_primary
) VALUES
    (1, 1, 'images/black-tea.jpg', 1, 1),
    (2, 2, 'images/basmati-rice.jpg', 1, 1),
    (3, 3, 'images/cotton-shirt.jpg', 1, 1),
    (4, 4, 'images/steel-bottle.jpg', 1, 1),
    (5, 5, 'images/oat-biscuits.jpg', 1, 1),
    (6, 6, 'images/laundry-powder.jpg', 1, 1),
    (7, 7, 'images/hand-wash.jpg', 1, 1),
    (8, 8, 'images/bath-towel.jpg', 1, 1),
    (9, 9, 'images/notebook.jpg', 1, 1),
    (10, 10, 'images/storage-box.jpg', 1, 1),
    (11, 11, 'images/sunflower-oil.jpg', 1, 1),
    (12, 12, 'images/red-lentils.jpg', 1, 1);

INSERT INTO PriceHistory (
    price_record_id, item_id, staff_id, previous_price, new_price, change_reason,
    effective_at
) VALUES
    (1, 1, 13, 690, 730, 'Supplier rate revision', '2026-12-11 09:01:00'),
    (2, 2, 13, 840, 880, 'Supplier rate revision', '2026-12-11 09:02:00'),
    (3, 3, 13, 1200, 1240, 'Supplier rate revision', '2026-12-11 09:03:00'),
    (4, 4, 13, 1550, 1590, 'Supplier rate revision', '2026-12-11 09:04:00'),
    (5, 5, 13, 280, 320, 'Supplier rate revision', '2026-12-11 09:05:00'),
    (6, 6, 13, 580, 620, 'Supplier rate revision', '2026-12-11 09:06:00'),
    (7, 7, 13, 460, 500, 'Supplier rate revision', '2026-12-11 09:07:00'),
    (8, 8, 13, 950, 990, 'Supplier rate revision', '2026-12-11 09:08:00'),
    (9, 9, 13, 320, 360, 'Supplier rate revision', '2026-12-11 09:09:00'),
    (10, 10, 13, 780, 820, 'Supplier rate revision', '2026-12-11 09:10:00'),
    (11, 11, 13, 610, 650, 'Supplier rate revision', '2026-12-11 09:11:00'),
    (12, 12, 13, 410, 450, 'Supplier rate revision', '2026-12-11 09:12:00');
