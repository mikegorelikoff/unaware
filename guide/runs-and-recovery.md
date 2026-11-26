# Runs and recovery

An objective becomes a run with an ID. A run records tasks, dependencies, attempts, verification results and its current state. The default state directory is `_factory/runtime` inside the project. Preserve that directory when resuming work.

| Situation | Ask your host |
| --- | --- |
| You lost the conversation | “Inspect the existing factory runs in this project. Show their IDs and states.” |
| A task is blocked | “Inspect run ID. Show the blocking condition, the last attempt and its evidence.” |
| You want to stop new work | “Pause run ID. Report the state after the pause.” |
| You are ready to continue | “Resume run ID. Recheck its state before dispatching work.” |
| You need the execution history | “Show the chronological event trace for run ID.” |

Replace `ID` with the actual run identifier. Open the session in the original project and provide its state directory if you used a custom location. A paused run can still have in-flight work. A waiting task may require a named signal or an input file matching its recorded digest.

[Verification and delivery](verification.md) · [Troubleshooting](faq.md)
