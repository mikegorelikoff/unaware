<p align="center"><img src="assets/banner.svg" alt="unaware — durable engineering runs for coding agents" width="100%"></p>

<p align="center">
  <a href="https://github.com/mikegorelikoff/unaware/releases/latest"><img alt="Latest release" src="https://img.shields.io/github/v/release/mikegorelikoff/unaware?color=28745e"></a>
  <a href="guide/README.md"><img alt="Read the guide" src="https://img.shields.io/badge/docs-guide-28745e"></a>
</p>

**Give Codex or Claude Code an engineering objective, close the chat, and pick up the same run later.** unaware records the work in your project and checks what the workers deliver against the acceptance conditions.

## Quickstart

On Apple silicon or ARM64 Linux, with Git and curl installed, run:

```sh
curl -fsSL https://github.com/mikegorelikoff/unaware/releases/latest/download/install.sh | sh
```

To give the factory work in your browser, initialize a project and launch its local workspace:

```sh
factory="$HOME/.software-factory/bin/unaware"
"$factory" init ~/projects/my-product
"$factory" ui --project ~/projects/my-product
```

Open **http://127.0.0.1:8844/** and choose **New objective**. Watch the stack decision, workers, application checks and merge status as the run progresses. [Operator workspace guide](guide/operator-workspace.md)

![Runs in the local operator workspace](assets/workspace-runs.png)

To use the chat interface, open a **fresh Codex or Claude Code session** in a Git project and say:

```text
Activate software-factory
```

When the agent replies **SOFTWARE FACTORY ONLINE — Awaiting objective.**, try a small change:

> Create a rectangle area function for integer inputs. Verify that 3 × 4 gives 12 and 0 × 9 gives 0. Show me the candidate and the verification results.

[Walk through your first run](guide/getting-started.md) · [Browse the Wiki](https://github.com/mikegorelikoff/unaware/wiki)

## How it works

| Stage | What happens |
| --- | --- |
| Plan | Your host agent translates the objective and acceptance cases into tasks with explicit dependencies. |
| Execute | Workers produce candidate changes. The runtime records attempts, waits and results in local project state. |
| Verify | The factory checks the delivered candidate against the admitted cases and keeps the evidence. |
| Review | Inspect the result and its Git tree. You can review a delivery before deciding whether to integrate it. |

A new chat can inspect a run ID and report which checks passed, which task is blocked, and what can be resumed. [Runs and recovery](guide/runs-and-recovery.md)

## Documentation

[Installation and agent setup](guide/install-and-agents.md) · [Factory analytics and cost](guide/factory-analytics.md) · [Checks and delivery](guide/verification.md) · [Package a web app and API](guide/package-a-product.md) · [Troubleshooting](guide/faq.md) · [Releases](https://github.com/mikegorelikoff/unaware/releases)
