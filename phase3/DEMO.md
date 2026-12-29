# Ten-minute live demo

**Opening question**  How can two depots send ten packs without charging for twenty?

Before the session, run the loader once, check PASS and open the demo, query, transaction and verification tabs. In Workbench use the numbered files and run each tab's USE statement. In the classic client use the paths in the [README](../README.md). The [captured demo](evidence/02_demo.txt) is a fallback if the projector or connection fails.

| Time | Speaker | Action and result |
| --- | --- | --- |
| 0:00–0:40 | Mujtaba | Introduce the question. Show 55 populated tables and the zero violations in the load results. |
| 0:40–2:00 | Mujtaba | Set @checkout to 12 and run ShowCart. Ten packs at Rs. 410 cost Rs. 4,100. Today's Rs. 450 would add Rs. 400. Ask where the ten packs came from. |
| 2:00–3:20 | Aniq | ShowStock returns six at I-8 and four at G-11. The ten-unit window total repeats on each row. Show Q06 if time permits. Both holds cleared. |
| 3:20–4:40 | Salman | ShowRoutes connects slots 12 and 13 to zone 12. Closed slots record past bookings. Q07 shows why checkout 1 selected zone 1 when two zones overlapped. |
| 4:40–6:00 | Sheharyar | Run the order ID lookup before ShowFulfilment. It returns ten delivered units and two parcels. Q10 confirms that Rs. 30 plus Rs. 30 equals one Rs. 60 delivery fee. The invoice is Rs. 4,160. |
| 6:00–7:20 | Ali | ShowSettlement proves a single Rs. 4,160 collection with zero charge error. Compare the extra calls for checkouts 3 and 11. One shirt returned at Rs. 1,200 and one cancelled unit credited at Rs. 590. |
| 7:20–8:20 | Aniq | Run the full savepoint script in one session. Show 38 → 41 → 39 → 38. A full rollback discards the recount. |
| 8:20–9:10 | Salman and Sheharyar | Contrast the slot and shipment plans. All 13 slots share a date. The partial shipment filter reads just one index entry. |
| 9:10–10:00 | Ali | Run verification. Seven invalid writes were rejected, the exact capacity boundary succeeded and the duplicate movement left stock unchanged. Return to the opening question. The order controls billing and shipments carry allocations. |

## Rehearsal checks

- Run the SET statements and the five calls in the same session. If a tab was reconnected, set the checkout again. Do not reinstall the schema between speakers.
- For a shorter recovery path, run the whole demo file and move between its result grids. Use [query results](evidence/03_queries.txt) and [plans](evidence/04_plans.txt) for comparisons.
- If the instructor changes the checkout, use 3 for a physical return or 11 for a partial delivery. Checkout 13 expired, so only the basket step has rows. No live writes are needed to switch cases.
- Keep each student's record of what they changed, which test they ran, its result, and what they learned. Use those notes for the final personal reflection.
