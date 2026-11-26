# Operate the factory in a browser

## Start your workspace

Install the public release, then run these commands in a terminal. Choose a new directory for a new product, or the root of an existing supported Git project. Git needs your commit name and email when initializing a repository. Each developer uses their own authenticated model provider.

```sh
factory="$HOME/.software-factory/bin/unaware"
"$factory" init ~/projects/my-product
"$factory" ui --project ~/projects/my-product --port 8844
```

Open **http://127.0.0.1:8844/** in your browser. The server binds to loopback. By default the planning host is Claude; pass `--host codex` to use a signed-in Codex installation. Each project stores its runtime data under `_factory/runtime`. Reopening the same project and state restores its history.

## Give the factory a product objective

Choose **New objective** in Runs. Describe what someone should be able to do. A useful first request is:

> Build a personal task board I can operate by keyboard. Add tasks, mark them complete, filter open items and retain them when I reload the page. Show visible feedback for an empty task title. Choose the stack and verify the journey.

Follow the objective from planning through implementation, verification and delivery. Open the run for the selected stack, alternatives, observed attempts and evidence. In Agents, inspect the provider, assigned path, lifecycle and last checkpoint. A queued job may have no active worker yet. A missing observation is displayed as unavailable.

## Find and save a working set

Type into **Search runs**, **Search agents** or **Search merge queue** in the list toolbar. On a phone, the search field occupies the full row above the filters. In Runs, combine **Stage** and **Provider**. Agents has **State** and **Provider**. Merge queue has **State** and **Target**. Select several values in one menu to match any of them. Selections across menus and the search text must all match.

For example, open Agents and choose an observed failure state and the provider you want to investigate. The menus offer values present in the current project. Each selected value has a removable chip. **Clear filters** removes the list facets and search text. In Runs, an exact Stage selection changes the preset to **All** so the preset does not hide matching work. Save the view to restore its search, sort and facets later. The URL also retains the selected view.

## Track work on a board

Open **Runs** or **Agents** and choose **Board**. Follow work across Queued, Running, Verifying, Blocked and Done. Additional recorded states appear when present. The same search, filters and sort apply to both layouts. Choose a run title to inspect its history, or select a linked task to open its evidence. Provider badges show the assigned provider’s name and initials. Task cards also show the assigned role and the latest attempt’s model when recorded. The runtime moves cards when it records a state transition.

![Factory work distributed across five recorded workflow stages](../assets/workspace-board.png)

## Inspect a task

Open a task from its run, agent assignment or task metrics. The task opens on its own page inside the fixed workspace frame. Its local address uses `/tasks/<run-id>/<task-id>`. Copy the full URL to reopen the task directly. Browser Back and Forward restore the preceding view, and **Back to run** opens its parent run. Start with the assigned file and current result. Review the visible change, its baseline and candidate evidence, then follow the ordered attempts. The factory records the provider, model and outcome when observed. A failed check can lead to a repair against the same acceptance criteria. Use the verification receipt and Git identity to locate the exact candidate. Missing or withheld file previews are labeled.

The sidebar, header and rounded workspace frame stay in place while the working area scrolls through a long diff. On a phone, open the drawer to change destinations.

In **Changes**, the filename carries an Added, Modified, Removed or Unchanged badge. Signed counts show additions and removals across the compared file, even when the visible patch is truncated. In the example below, the accepted sort function adds three lines and removes one. The base commit and candidate tree identify the exact comparison. The UI can withhold a sensitive file or show a pending preview while work is in progress. **Execution** shows each attempt’s outcome, provider, assigned role, observed model, timestamps and lifecycle. **Verification** shows the checks, repairs, exact tree and receipt hashes available for this task. A skill-bound verifier can also report its expected and observed digests and result. Choose **Open task evidence** to inspect the project-scoped JSON.

![A verified task showing the exact delivered file and bounded patch](../assets/workspace-task.png)

## What v0.2 verifies

| Application requirement | Build path | Acceptance evidence |
| --- | --- | --- |
| Personal interactive browser app with local state | HTML, CSS and JavaScript with browser storage | A real Chromium session performs the submitted operations and assertions at a narrow viewport. Node and a supported Chromium installation must be available locally. |
| Interactive React application | An App.jsx component compiled with the bundled React toolchain, plus optional CSS | The same browser journey runs against the compiled production files. The delivered ZIP includes the React client and can run offline. |
| Shared service with persistent data | Standard-library Python WSGI and SQLite | HTTP checks open separate connections and can restart the service before checking persisted state. The isolated service verifier requires macOS. |
| Existing supported Python project | Existing WSGI entry point, unchanged project tests and pinned offline pure-Python wheels | The build verifies wheel hashes, runs the original unittest suite and exercises the new journey against the candidate. |

The planner records its reason for choosing a profile and considered alternatives. An incompatible manifest, missing tool or unverified scenario can block a run. Read the recorded reason before changing the objective.

## Read the metrics

Use the **Analytics** group in the sidebar. **Overview** summarizes current factory work. **Delivery** follows candidates through build checks and merge. **Tasks** breaks out attempts, closed worker seconds, tokens and reported USD by run and task. **Agents** groups observed execution by provider and model. **Usage & cost** shows token and price coverage. A token receipt can exist without a price. A missing price stays unavailable, while a recorded zero remains zero. USD is provider-reported usage and can differ from the invoice. Dates are UTC.

Search and sort the task table to find expensive or repeated work, then open its run or task. Choose a UTC date range in the analytics header to scope dated activity. Current-state counts carry a current-state label. Use Table or Graph on comparable breakdowns to examine the same filtered records. Choose a measure when units differ. Available controls include run scope, text search and section-specific filters. Cmd/Ctrl+B collapses the sidebar to icons. Cmd/Ctrl+K opens command search. On mobile use the navigation drawer.

![Factory metrics in the operator workspace](../assets/workspace-metrics.png)

[Analytics controls, time windows and cost examples](factory-analytics.md)

## Open the result

Open the delivery directory named in the objective details. It contains `application.zip`, `LAUNCH.md`, `application-build.toon` and the execution report. Extract the ZIP to an empty directory and use **its** launch command. The launch file describes the generated product. The factory workspace remains available separately. To serve two accepted deliveries together, see [Package a web app and SQLite API](package-a-product.md).

The build receipt identifies the base, Git tree, artifact hash and executed cases. A failed application journey retains evidence and can lead to a bounded repair against the same acceptance criteria. Keep the project state and pinned factory generation for later inspection.

## Follow automatic integration

The Merge queue shows the delivered candidate and its target, check, review and recorded decision. A configured loopback Gitea target can fast-forward an eligible candidate under standing project authority. The factory checks the exact head, required check and independent review; the landed receipt includes the revision read back from the target. A failed check, changed candidate or missing authority leaves a visible blocker.

To authorize publication, commit a project-specific .factory/integration.toon before submitting the objective. Configure the real loopback origin, repository, target, required check, CI actor and independent reviewer. For example:

```text
origin: http://127.0.0.1:3000
repository: example/product
target: main
check: integration
ci: test-bot
reviewer: auditor
auto_merge: true
publish_candidates: true
```

Start the workspace with the repository-scoped FACTORY_LOCAL_FORGE_TOKEN in its environment. The target must already contain the captured base. The independent CI and reviewer identities must post their own results in Gitea. Automatic publication pushes the admitted candidate branch and opens the pull request. The queue records the merge after reading the target back.

![Agents in the local workspace](../assets/workspace-agents.png)

Open the navigation drawer on a phone to switch views. Scroll the workspace pane to reach later records and open a row for its details.

![Mobile workspace](../assets/workspace-mobile.png)

Use a project-configured target for integration. Keep provider or Gitea tokens in the operator process environment. A project without integration settings can still produce a verified, runnable candidate.

[Terminal inspection](operator-cli.md) · [Verification and delivery](verification.md) · [Recovery](runs-and-recovery.md)
