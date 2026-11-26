# How the factory works

Suppose you ask for a rectangle area function. You talk to the host agent in Codex or Claude Code. Behind that conversation, three different things happen: a plan fixes what counts as correct, a worker proposes the code, and a verifier checks that proposal. Separating these jobs lets you see exactly which claim has been tested.

![From the operator's objective to the host, worker and independent verifier. The controller persists the run throughout.](../assets/factory-architecture.png)

| Who or what | What it does for the rectangle task | What you can inspect |
| --- | --- | --- |
| You, the operator | Name the file and function, supply ordinary and boundary cases, decide whether to integrate | Your original request and the admitted cases |
| Host agent | Reads project instructions, selects a supported check, proposes tasks and reports progress | Run ID, proposed paths, dependencies and plan |
| Local controller | Admits the plan, schedules eligible tasks and records attempts and evidence in durable state | Status, event history, worker attempts and blockers |
| Provider worker | Receives a bounded assignment and proposes the contents of the target file | Candidate bytes and recorded provider identity |
| Verifier and delivery operation | Run the admitted checks, assemble the verified files against the Git base and retain the resulting tree | Check results, base, candidate tree and delivery report |

**One task or several?** Area and perimeter can be independent tasks if each owns its own file. A third task that consumes both outputs should depend on them. The scheduler can run up to two eligible tasks concurrently when the selected policy allows it. With one eligible task, or a lower concurrency limit, work proceeds serially.

**What survives the chat?** The default project state lives in `_factory/runtime`. The host normally writes the plan to `_factory/runs/<id>/plan.toon`. A replacement session can read task states, attempts, dependencies and recorded results. To keep execution running after the host turn ends, explicitly ask for detached execution and confirm that the controller started.

**What travels with the installation?** Each release installs a generation under your account. A run stays bound to the generation that admitted it. Updating the factory changes which generation receives new submissions. Preserve the old generation and the original project state while a run is active.

[Run the example](getting-started.md) · [Talk to the factory](operator-prompts.md) · [Recover a run](runs-and-recovery.md)
