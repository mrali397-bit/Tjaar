-- Run once in an empty database. Stop on the first error.
SET NAMES utf8mb4;
SET SESSION sql_mode = 'STRICT_TRANS_TABLES,ONLY_FULL_GROUP_BY,NO_ENGINE_SUBSTITUTION,NO_ZERO_DATE,NO_ZERO_IN_DATE,ERROR_FOR_DIVISION_BY_ZERO';

SOURCE phase2/mujtaba/01_accounts.sql
SOURCE phase2/aniq/02_catalog.sql
SOURCE phase2/mujtaba/03_cart_lines.sql
SOURCE phase2/ali/04_checkout.sql
SOURCE phase2/salman/05_delivery.sql
SOURCE phase2/aniq/06_inventory.sql
SOURCE phase2/sheharyar/07_orders.sql
SOURCE phase2/ali/08_finance.sql
SOURCE phase2/shared/09_audit.sql
SOURCE phase2/mujtaba/view.sql
SOURCE phase2/aniq/view.sql
SOURCE phase2/salman/view.sql
SOURCE phase2/sheharyar/view.sql
SOURCE phase2/ali/view.sql
START TRANSACTION;
SOURCE phase2/mujtaba/01_accounts_data.sql
SOURCE phase2/aniq/02_catalog_data.sql
SOURCE phase2/mujtaba/03_cart_lines_data.sql
SOURCE phase2/ali/04_checkout_data.sql
SOURCE phase2/salman/05_delivery_data.sql
SOURCE phase2/aniq/06_inventory_data.sql
SOURCE phase2/sheharyar/07_orders_data.sql
SOURCE phase2/ali/08_finance_data.sql
SOURCE phase2/shared/09_audit_data.sql
COMMIT;
SOURCE phase2/shared/verify.sql
