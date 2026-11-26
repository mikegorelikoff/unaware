# Verification and delivery

Give the host a concrete contract before workers start. For a small function, state the module, arguments and expected return values. For a file, specify its expected bytes or structured fields. The factory selects checks it can execute for that contract.

## Review a candidate

1. Ask for the run ID, original acceptance cases and verification report.
2. Inspect the exact Git base and candidate tree. Ask which checks ran against that tree.
3. Read failures and skipped cases. If you request a repair, compare its new result to the same original examples.
4. Decide whether to integrate the verified candidate. Delivering a candidate leaves the project’s checked-out branch in place.

Git delivery needs an existing base commit. A case that the factory cannot verify can block delivery. Ask for the unsupported condition and choose a check that actually captures the behavior you need.

[Try an example](getting-started.md) · [Inspect a blocked run](runs-and-recovery.md)
