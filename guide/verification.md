# Verification and delivery

Give the host a concrete contract before workers start. For a small function, state the module, arguments and expected return values. For a file, specify its expected bytes or structured fields. The factory selects checks it can execute for that contract.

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

## Acceptance conversation

> Show the original requirements in one column and the check that covers each in another. For each failed or uncovered requirement, show the evidence and leave it open. Give me the exact candidate before I decide about integration.

Open the report's **Git candidate** section. Compare its base and tree to the diff you inspect. If a repair produced a new tree, read the new report and repeat the check. An advisory review adds another opinion; an integration decision has its own authority. [A recorded example](worked-example.md)
