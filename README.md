# Tjaar · CS-220

Tjaar records how a retailer prices a basket, allocates stock across depots, schedules delivery and reconciles payments. The sample follows checkout 12 from ten packs of red lentils to a single Rs. 4,160 payment. [Rehearse the ten-minute demo](phase3/DEMO.md) or [review the query results and index plans](phase3/RESULTS.md).

The combined scripts require both core.sql and queries.sql under each of the five student folders. Merge all five modules before running the combined demo.

## Start in MySQL Workbench

Use MySQL Server 8.4, a new schema and a connection allowed to create tables, views, indexes, routines and triggers. In the handoff folder, open **Workbench/01_load.sql**. Enable stopping on errors and execute the whole script once. It creates `tjaar_phase3` with no DROP DATABASE. If that name already exists, stop and use another name. Never run the loader against production data.

1. Check for **55 tables, 793 rows, 10 minimum rows, 0 short tables**, followed by 20 zero violation counts and a Phase 3 PASS row. The checks assume the original seed.
2. Open **02_demo.sql**, run the SET statements and calls in order in the same tab. Each script selects the demo schema.
3. **03_queries.sql** runs all 15 reports. **04_plans.sql** runs the paired index experiments. **05_transactions.sql** rolls the count back. **06_verify.sql** repeats validation. Use a dedicated connection without pending edits.
4. To generate these six files from the repository, run `python phase3/bundle.py ../Workbench --database tjaar_phase3` with Python 3.9+ from the repository root. Choose an unused output directory. For another schema, change the database argument and regenerate.

## Start with the classic mysql client

From the repository root, run `mysql -u YOUR_USER -p`. Run the following lines at the mysql prompt. SOURCE paths are relative to that directory and use no trailing semicolon. Stop at any error.

```sql
CREATE DATABASE tjaar_phase3 CHARACTER SET utf8mb4;
USE tjaar_phase3;
SOURCE phase3/load.sql
SOURCE phase3/demo.sql
SOURCE phase3/queries.sql
SOURCE phase3/plans.sql
SOURCE phase3/transactions.sql
SOURCE phase3/verify.sql
```

For a clean copy of the **already loaded** Phase 2 sample, run `SOURCE phase3/install.sql` once and then `SOURCE phase3/verify.sql` in place of the load step. A partial DDL run cannot be rolled back as a unit. Start in a fresh schema if installation fails. The modular files use SOURCE, so use the generated versions in Workbench.

## Core responsibilities

Each named folder in [phase3](phase3/) contains a view, a trigger, a stored procedure and an index in `core.sql`, plus three reports in `queries.sql`. Assignments follow the Phase 2 modules. Each student should review the code, run a test, record their own changes and keep their own commit or PR reference for the final reflection.

| Student | Queries | View and procedure | Rule to demonstrate |
| --- | --- | --- | --- |
| [Mujtaba](phase3/mujtaba/) | Q01–03 | CartValue, ShowCart | Preserve the price at entry and limit quantity edits to open carts. |
| [Aniq](phase3/aniq/) | Q04–06 | CommittedStock, ShowStock | Block additional holds on unusable batches. AdjustStock posts a count and ledger entry atomically. |
| [Salman](phase3/salman/) | Q07–09 | ConfirmedRoutes, ShowRoutes | Protect confirmed places and live holds when reducing capacity. |
| [Sheharyar](phase3/sheharyar/) | Q10–12 | OrderFulfilment, ShowFulfilment | Prevent excess allocations. DeliverShipment completes dispatched shipments. |
| [Ali](phase3/ali/) | Q13–15 | OrderSettlement, ShowSettlement | Match payments to returns and prevent refund reassignment. |

## Data model and limits

The [Phase 2 loader](phase2/load.sql) resolves foreign keys in dependency order, loads 55 InnoDB tables and installs five base views. Phase 3 adds five module views and a shared LineOutcome view for Q11, seven persistent procedures, eight triggers and five indexes. The verification helper exists only during tests. See [seed checks](phase2/shared/verify.sql) for cross-table invariants.

- A session owns a cart. A cart can have multiple checkout attempts. A completed checkout links to a sales order. Use foreign keys to follow the chain even where sample IDs happen to match.
- InventoryReservation links a cart line to a batch. SlotReservation connects checkout to a warehouse through DeliverySlot and WarehouseCoverage. ShipmentItem assigns purchased quantities to shipments. Aggregate at line level before adding prices.
- ReturnItem identifies a shipment item. RefundTargets resolves a physical return or a direct cancellation back to the purchased line. OrderSettlement totals successful transactions independently to avoid multiplying retries.
- The triggers cover the documented write paths. Cross-table audits still matter for other changes, such as inserting a new slot reservation, changing a payment's order or deleting a cart line. The fixture represents historical cases. Q05 uses the server date to check expiry.
- Use [transactions.sql](phase3/transactions.sql) for repeatable practice. [commit_example.sql](phase3/commit_example.sql) is a separate, one-time exercise on a disposable seed. It adds two permanent ledger entries, taking the total to 795. Never call AdjustStock inside a caller-owned transaction. It starts and finishes its own.

The individual reports and student IDs stay outside the source tree. Capture personal learning and contribution details during rehearsal.
