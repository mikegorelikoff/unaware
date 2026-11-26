# A real run from plan to Git tree

This example was executed on macOS ARM64 with the published v0.1.0 runtime, a signed-in Claude worker and a fresh local Git repository. The plan was submitted through the installed launcher to make the inputs repeatable. The records below are excerpts of that run. The identifiers belong to its disposable repository.

## Before execution

| Input | Value |
| --- | --- |
| Run / task | `rectangle` / `area` |
| Expected output | A file named `area.py` defining `area(width, height)` |
| Ordinary case | `area(3, 4) == 12` |
| Boundary case | `area(0, 9) == 0` |

We paused immediately after submission. Status showed `state: paused` for the run and `state: queued`, `attempt: 0` for the task. At that point the plan existed on disk and the worker had not begun. After resume, the foreground controller started the worker.

## What the worker returned

Reading the delivered Git blob produced:

```python
def area(width, height):
    return width * height
```

The runtime applied the two admitted cases. Status became `complete` for the run and `verified` for the task. The report recorded one verified artifact, first-pass acceptance 1/1 and zero repeat attempts. In this report 1/1 counts **tasks**. The task itself had **two** cases. These examples establish the requested integer behavior on those inputs. They do not establish validation for strings or a policy for negative dimensions.

## What delivery produced

| Record | Observed value |
| --- | --- |
| Git base | `d9999c555ca80fea53c6f6fc90e2616e966770f2` |
| Verified Git tree | `842bb714612cacca8e0525c4d09f5d50ac256cd5` |
| SHA-256 of the candidate file | `a7e9526b9ed5e7dc67a0ea7ceb16e0a7a3bd0bb29a65af80a1df71f4ecc4c43a` |
| Report in the example project | `_factory/runs/rectangle/delivery/report.md` |

A diff from the base to the tree showed one new file with two lines. Reading `TREE:area.py` returned the function above. The branch still pointed at its original base. The tree identifies the entire snapshot, while the SHA-256 identifies the exact bytes of this one file.

## Try a different contract

Ask for a second function in a distinct file, such as perimeter(width, height). Supply ordinary and boundary examples explicitly. Ask the host to show the two tasks and dependencies before submission. After delivery, inspect each result and compare the reported peak concurrency with the plan. Two independent tasks are eligible for parallel execution; the actual overlap appears in the run timeline.

[Try the same objective in chat](getting-started.md) · [Read your own tree](operator-cli.md)
