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

## Choose the next action from the observed state

![Three recovery paths for a paused run, a wait condition and a rejected candidate.](../assets/run-recovery.png)

1. **Find the run.** Reopen the original project. Ask to list persisted runs in its state directory. Match the objective as well as the ID, especially when several runs touch the same file.
2. **Inspect its last attempt.** Read the task ID, current state, evidence and blocker. An interrupted chat, a stopped controller and an uncertain provider outcome require different decisions.
3. **Act on the specific condition.** A paused run needs permission to resume dispatch. A waiting task needs the named signal, Git condition or matching input bytes recorded in its plan. A rejected candidate can be repaired against the existing criteria. A real provider with an unknown external effect needs reconciliation before retry.
4. **Read the new state.** Ask what changed, which attempts are still verified, and whether any new work started. Keep the original run ID for a continuation.

For an operator handoff, share the state directory and run ID through your normal project channel. A report is useful for review; continuing execution also requires the state and its pinned installation. [Copyable commands](operator-cli.md)
