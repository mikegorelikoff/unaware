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

## What v0.2 verifies

| Application requirement | Build path | Acceptance evidence |
| --- | --- | --- |
| Personal interactive browser app with local state | HTML, CSS and JavaScript with browser storage | A real Chromium session performs the submitted operations and assertions at a narrow viewport. Node and a supported Chromium installation must be available locally. |
| Interactive React application | An App.jsx component compiled with the bundled React toolchain, plus optional CSS | The same browser journey runs against the compiled production files. The delivered ZIP includes the React client and can run offline. |
| Shared service with persistent data | Standard-library Python WSGI and SQLite | HTTP checks open separate connections and can restart the service before checking persisted state. The isolated service verifier requires macOS. |
| Existing supported Python project | Existing WSGI entry point, unchanged project tests and pinned offline pure-Python wheels | The build verifies wheel hashes, runs the original unittest suite and exercises the new journey against the candidate. |

The planner records its reason for choosing a profile and considered alternatives. An incompatible manifest, missing tool or unverified scenario can block a run. Read the recorded reason before changing the objective.

## Read the metrics

Open **Metrics** and select a page. Insights summarizes work in the current project. SDD Flow shows progression through the factory, build outcomes and integration results. People SDD Activity shows recorded worker assignments and attempts. Non-SDD Activity reports whether an external work source exists. AI Usage sums token receipts and shows the share of attempts that reported usage. Dates are UTC. A missing receipt can lower coverage even when the displayed token total stays the same. Billing and human activity need their own data sources.

![Factory metrics in the operator workspace](../assets/workspace-metrics.png)

## Open the result

Open the delivery directory named in the objective details. It contains `application.zip`, `LAUNCH.md`, `application-build.toon` and the execution report. Extract the ZIP to an empty directory and use **its** launch command. The launch file describes the generated product. The factory workspace remains available separately.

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

Open the navigation drawer on a phone to switch views. Scroll the page to reach later records and open a row for its details.

![Mobile workspace](../assets/workspace-mobile.png)

Use a project-configured target for integration. Keep provider or Gitea tokens in the operator process environment. A project without integration settings can still produce a verified, runnable candidate.

[Terminal inspection](operator-cli.md) · [Verification and delivery](verification.md) · [Recovery](runs-and-recovery.md)
