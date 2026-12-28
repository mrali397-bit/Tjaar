# Phase 3 implementation and test record

The MySQL 8.4.13 run used the original Tjaar sample. [Load output](evidence/01_load.txt) shows 793 records across 55 tables, at least ten per table, and zero violations across all 20 Phase 2 checks. The 15 queries below ran with ONLY_FULL_GROUP_BY enabled. Currency is PKR.

## Queries and reference results

Use [queries.sql](queries.sql) in the classic client or open the generated 03_queries.sql. The [captured rows](evidence/03_queries.txt) appear in this order.

| ID | Method and question | Observed result |
| --- | --- | --- |
| Q01 | Compare price changes to a scalar average over converted carts | Five above average. Cart 12 increased by 400. |
| Q02 | Exclude completed attempts with NOT EXISTS, then group expiries | Cart 13 expired with two units worth 2,440 at entry. |
| Q03 | Group a ten-minute range by cart and rank by unit count | Cart 13 ranked first with two additions. |
| Q04 | Compare requested units with reservations across distinct depots | Checkout 12 committed ten units with zero shortfall. |
| Q05 | Find shared SKUs with EXISTS and rank their sellable stock | G-11 had 42 physical units and I-8 had 38. Both batches expire on 31 May 2027, when the sellable amounts drop to zero if unchanged. |
| Q06 | Sum holds and sales by batch for TJ-7012 | Batches 12 and 13 supplied six and four. Both cleared all held units. |
| Q07 | Rank the candidates of each zone evaluation | Checkout 1 chose zone 1 ahead of zone 2. |
| Q08 | Group confirmed places by checkout and zone across warehouses | Checkout 12 had two slots in zone 12. |
| Q09 | Calculate a weighted confirmation rate by zone | Zone 12 used 2 of 45 places, or 4.44%. |
| Q10 | Aggregate shipment fees before joining the invoice | Two parcels, 60 in fees, zero discrepancy, 4,160 total. |
| Q11 | Reconcile purchased and delivered units at the net item price | Order 11 had three delivered and one cancelled. (4 × 610 − 80) / 4 = 590. |
| Q12 | Aggregate cancelled units on scheduled partial shipments | PK-9011 had one affected line and one missing unit. |
| Q13 | Resolve refund targets and compare with discounted snapshots | All 11 matched. Ten were returns and one was a cancellation. |
| Q14 | Rank net collections above the mean | Five orders qualified. Order 12 retained 4,160. |
| Q15 | Self-join failed attempts to the first later success | Order 8 recovered after 60 seconds. Its failed charge added no revenue. |

## Index experiment

[plans.sql](plans.sql) compares two EXPLAIN ANALYZE executions of each focused lookup with identical predicates and projections. The first hides the candidate using IGNORE INDEX. The second leaves the optimizer free to choose. Read actual rows at the base access step in the [saved plans](evidence/04_plans.txt). Each step ran once. These counts measure the lookup inside a report, not its final grouped row count or end-to-end speed.

| Filter | New index columns, in key order | Baseline rows | With index | Interpretation |
| --- | --- | ---: | ---: | --- |
| Q03 cart activity | added_at, cart_id, quantity | 14 | 2 | A covering time range replaces a cart-ordered scan. The grouping needs a temporary table and took longer on this run. |
| Q06 dispatch | reference, movement_type, batch_id | 40 | 4 | The order reference selects the relevant ledger entries. Reading movement quantities in the full query still needs table data. |
| Q09 slot date | starts_at, coverage_id, maximum_capacity | 13 | 13 | Every slot starts that day. The narrowed projection can use the index alone, but the full query also checks status. |
| Q12 shipment queue | shipment_status, estimated_delivery_at, order_id | 13 | 1 | The status equality precedes the time range, isolating PK-9011. |
| Q15 failed payments | result, occurred_at, payment_id | 13 | 1 | Only one failed attempt enters the recovery search. The existing payment key supports finding retries. |

Each additional index consumes space and adds work on writes. Keep the stock and exception lookups as the first candidates for larger trials. Compare the full cart and slot reports across several days of data and repeated runs before retaining those indexes in production. A small, warm sample cannot establish a general latency improvement.

## Transactions and validation

[verify.sql](verify.sql) stops on unexpected results and verifies individual error messages. It checks nine business results, rejects two cart edits, a hold on quarantined stock, a capacity cut below demand, an allocation above the purchased quantity, a cross-order refund and a refund reassignment. A capacity cut exactly equal to demand succeeds. The fixture changes roll back.

- [Savepoint example](evidence/05_transactions.txt) locks batch 12 at 38. Two edits take it to 41. Returning to the savepoint leaves 39. Full rollback restores 38.
- [Failed two-write operation](evidence/06_verify.txt) reuses movement ID 120. AdjustStock updates the locked batch first. Duplicate-key error 1062 on the insert triggers ROLLBACK and RESIGNAL. The test confirms the original stock remains.
- [Committed correction](evidence/07_commit.txt) runs separately on a fresh copy. The first call commits 39 packs. The reversing call commits 38. The ledger also sums to 38 and all 20 sample checks remain clear. The two extra events are permanent.

The procedures return historical evidence for a selected checkout. For the final presentation, use the [ten-minute guide](DEMO.md) and the [demo output](evidence/02_demo.txt).
