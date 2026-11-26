# Verification and delivery

For a product objective, the workspace planner proposes observable acceptance steps before dispatch. When supplying a plan directly, give the host a concrete contract before workers start. For a small function, state the module, arguments and expected return values. For a file, specify its expected bytes or structured fields. The factory selects checks it can execute for that contract.

## Review a candidate

1. Ask for the run ID, original acceptance cases and verification report.
2. Inspect the exact Git base and candidate tree. Ask which checks ran against that tree.
3. Read failures and skipped cases. If you request a repair, compare its new result to the same original examples.
4. Decide whether to integrate the verified candidate. Delivering a candidate leaves the project’s checked-out branch in place.

Git delivery needs an existing base commit. A case that the factory cannot verify can block delivery. Ask for the unsupported condition and choose a check that actually captures the behavior you need.

[Try an example](getting-started.md) · [Inspect a blocked run](runs-and-recovery.md)

## Match the check to your requirement

| Requirement | What to supply before work starts | What to inspect afterwards |
| --- | --- | --- |
| Exact fixture | An independently known SHA-256 | Digest of the delivered bytes and the comparison result |
| Typed configuration | JSON or TOML key paths and expected scalar values | Observed values and types, including the distinction between 1 and "1" |
| Integer function | Function name, argument vectors and expected integers | Results for each admitted case and the delivered function body |
| Existing Python application | A supported profile, approved base and independently defined checks | Exact candidate tree, test or build report, and any uncovered behavior |

For an exact fixture, hashing the worker's output after the fact identifies the file but cannot show it was the required file. For a function, one successful example says nothing about a boundary case you never supplied.

![The approved base, verified tree and operator decision are distinct parts of a delivery.](../assets/candidate-review.png)

## Reproduce an application result

Open the delivered run in the workspace. Confirm that the build receipt has the expected Git tree, contract digest, passed checks and artifact SHA-256. Extract the delivered application.zip into an empty directory. Follow the command in LAUNCH.md from that directory, then repeat the user journey. A React browser delivery includes a locally bundled client and compiled modules. A WSGI service uses the database location given in its launch instructions.

If an assertion failed, open the task’s Verification tab. Inspect the failed attempt and its subsequent repair, then check that the accepted result points to the same contract. An explicitly configured automatic integration must also satisfy the target's independent check and review before the merge is confirmed. [Application delivery in the workspace](operator-workspace.md)

## Acceptance conversation

> Show the original requirements in one column and the check that covers each in another. For each failed or uncovered requirement, show the evidence and leave it open. Give me the exact candidate before I decide about integration.

Open the report's **Git candidate** section. Compare its base and tree to the diff you inspect. If a repair produced a new tree, read the new report and repeat the check. An advisory review adds another opinion; an integration decision has its own authority. [A recorded example](worked-example.md)
