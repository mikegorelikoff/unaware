# What to say to the factory

Talk to your host in your normal language. The examples below are chat messages you can copy. Only the idle greeting has fixed wording. Plans, IDs and reports come from your project.

## Start a new objective

> Activate software-factory

Wait for **SOFTWARE FACTORY ONLINE — Awaiting objective.** Then give the agent four pieces of information: the outcome, the files or source to use, examples of correct behavior, and the deliverable you want.

> In this repository, add area(width, height) to area.py. Use integers. For (3, 4) expect 12 and for (0, 9) expect 0. Use the current commit as the base. Run both checks, then show me the run ID, candidate tree and evidence. Stop at the candidate.

If you already have a specification, identify it by path and name the section that governs acceptance. For an existing module, tell the host which behavior must be preserved. A story title alone rarely tells the verifier what output to expect.

## Choose how much control to retain

| At this point | Say this | What to look for |
| --- | --- | --- |
| Before starting work | “Show me the proposed tasks, target files and checks. Wait for my go-ahead before submitting.” | Each requested behavior has an executable check or an explicit coverage gap. |
| After admission | “Show the persisted plan and its run ID. Which tasks can run together?” | Stable IDs, unique output paths and dependency edges. |
| During work | “Inspect this run. Summarize completed tasks, active attempts and anything waiting.” | An observed state and the reason for any wait. |
| Leaving the chat | “Start the admitted run detached. Confirm controller startup and give me the state directory and run ID.” | A startup receipt and enough information for the next session. |
| A candidate failed | “Show the failed case and observed output. Repair that task against the original examples.” | The failed attempt is retained. A new attempt must satisfy the same gate. |
| Ready to review | “Give me the base commit, candidate tree, report path, passed checks and uncovered requirements.” | You can inspect the same Git objects and evidence yourself. |

Autonomous mode carries admitted work through verification. In interactive mode the host offers actions for the observed state. Choose from the **latest** menu. If state changes, ask for the refreshed menu before selecting an action. Read-only inspection and authority to pause, resume or deliver are distinct.

## A useful handoff between people or chats

Copy the project location, state directory, run ID and last known blocker or candidate. A teammate needs access to that project **and its state**. A fresh clone of the source repository alone does not recreate a local run.

> Open this project. Inspect run rectangle in _factory/runtime. First report its current state, last verified task and available actions. Wait before changing anything.

[First run](getting-started.md) · [Interpret the evidence](verification.md) · [Operations from a terminal](operator-cli.md)
