# Operating the unaware software factory

Give Codex or Claude Code an engineering objective and examples of what “correct” means. The host plans the work, the local runtime coordinates workers, and verification produces evidence tied to a candidate. You can inspect the candidate before deciding what goes into your branch.

![Engineering work moves from an objective through execution and independent verification to a reviewable Git candidate.](../assets/factory-architecture.png)

**First visit?** Start with [Your first run](getting-started.md). It takes you from the installer to inspecting a real Python file.

| What are you trying to do? | Open this page |
| --- | --- |
| Give the factory work in a browser and watch its agents | [Operator workspace](operator-workspace.md) |
| Investigate task execution, filters, charts and cost coverage | [Read factory analytics](factory-analytics.md) |
| Understand who does the planning, execution and verification | [How the factory works](how-it-works.md) |
| Install for yourself or your team and confirm the host sees it | [Installation and agents](install-and-agents.md) |
| Give it an objective, set boundaries or hand work to someone | [What to say to the factory](operator-prompts.md) |
| See what a successful run actually produced | [Worked example and evidence](worked-example.md) |
| Return after an interruption, pause work or diagnose a wait | [Runs and recovery](runs-and-recovery.md) |
| Review a change and decide whether to integrate it | [Verification and delivery](verification.md) |
| Run a verified web app and API together | [Package a product for one host](package-a-product.md) |
| Inspect the same state directly from a shell | [Operator CLI](operator-cli.md) |
| Diagnose installation, provider or verification failures | [Troubleshooting](faq.md) |

The public release supports Apple silicon and ARM64 Linux. Each developer uses their own signed-in provider account. Project-native Python test and stateful application sandbox profiles have additional macOS requirements. [Current release](https://github.com/mikegorelikoff/unaware/releases/latest)
