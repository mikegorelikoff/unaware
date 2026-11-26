# Read factory analytics

Use **Analytics** in the sidebar to investigate the current project. Start in Overview when you need to find a bottleneck. Open Tasks when you already know the work item. The per-run and per-task numbers come from the same durable attempts that appear in the operator workspace.

| Destination | Question | How to investigate |
| --- | --- | --- |
| Overview | Where is work waiting? | Check in-progress and rejected tasks, current candidates and confirmed merges. Compare dispatches and verified attempts in the daily execution trend. |
| Delivery | Is verification or integration holding up a release? | Inspect passing and failing application checks by stack, current queue states and the execution span for a candidate. Open Merge queue for its exact head, gate and decision. |
| Tasks | Which assignment consumed time or needed another attempt? | Search for its file or task ID. Compare attempts, closed worker seconds, tokens and USD. Open the task to inspect its change and verification evidence. |
| Agents | Which workers actually ran? | Compare dispatched providers, assigned roles, active tasks and recorded skill bindings. Provider activity includes deterministic dispatches where applicable. |
| Usage & cost | Which runs and models account for measured usage? | Inspect the token and cost coverage beside the totals. For runs with complete receipts, compare the median observed usage per current candidate. |

![Factory overview with a project-scoped trend and KPI summary](../assets/workspace-metrics.png)

## Set the scope

On narrow screens open **Page controls** in the pinned header to reach the project run and period selectors. Open the period button to see the calendar and the **All history**, **Last 7 days**, **Last 30 days** and **Last 90 days** presets. To set a custom range, click its first and last calendar days, then choose **Apply dates**. Selecting one day and applying sets a one-day window. Use the month and year controls for older dates, or focus a day and move with the arrow keys. **Today** selects the current UTC day. Escape discards the draft. Custom ranges include both endpoints. Dates use UTC. The URL preserves the selected period when you reload or share a local view. A local link opens against that machine's running project.

Attempt counts and token usage follow the dispatch date. Verified-attempt counts follow completion time. An attempt can finish inside the selected dates after starting earlier. When an attempt ends after the window, its eventual token and cost receipt stays outside that window. Application verification uses the check's recorded timestamp. Select All history to include older records without timestamps. Cards labeled **current** show the latest observed task or queue state.

![Selecting an inclusive UTC date range in the workspace calendar](../assets/workspace-calendar.png)

## Switch between charts and tables

Open an indicator’s view menu to choose **Value**, **Graph** or **Table**. The figure remains visible and only that card changes. Choose **View observations** for the detailed rows behind it. For coverage, the breakdown counts measured and missing eligible attempts. For median cost, it lists the qualifying runs or tasks and their observed USD amounts. For a longer list, the observation dialog offers a row filter. Other indicators keep their own views. In a numeric breakdown, the graph and table use the same rows and section filter. Choose the graph measure to compare attempts, seconds, tokens or USD. Open the table for complete labels, keyboard sorting and task links. Large graphs include page controls.

## Understand usage and cost

**Closed worker seconds** sums the elapsed duration of completed attempts. Concurrent workers can therefore accumulate more worker seconds than the wall-clock span of their run.

**Observed tokens** sums measured provider receipts. **Token coverage** and **cost coverage** report how many eligible model attempts have each measurement. For example, cost coverage of 1/2 means that one of two model attempts reported a price. A missing measurement is unavailable. A recorded zero stays zero.

Claude reports a USD usage estimate. When its CLI supplies a cumulative charge after resuming a session, the factory attributes the additional amount to the resumed attempt. For example, a measured total of USD 0.0138302 followed by a cumulative USD 0.0177438 yields a second-attempt cost of USD 0.0039136. Provider billing may differ. Planner calls and providers without a price receipt have no task-level cost measurement.

![Measured cost and token coverage from a completed Claude task](../assets/workspace-cost.png)

[Operate the workspace](operator-workspace.md) · [Inspect a run from the terminal](operator-cli.md) · [Verification and delivery](verification.md)
