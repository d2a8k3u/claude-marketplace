# Claude Marketplace

Claude Code plugins in one marketplace: cross-project memory, a specialist agent team that takes a feature from your request to a reviewed change, a Slack board that drafts your replies, and dojo for thinking a problem through before you build it. Add the marketplace once, then install the plugins you want.

## Install

```bash
claude plugin marketplace add d2a8k3u/claude-marketplace
```

Then install each plugin you want with the command in its section under [Plugins](#plugins). Inside a Claude Code session, `/plugin` does the same from a menu. Start a new session to load the plugin.

If you added the marketplace when it was called `construct`, Claude Code keeps that name on your machine. Use `construct` wherever this page says `d2a8k3u-construct`, and do not add the marketplace again: installing from a second copy leaves the plugin enabled twice.

## Plugins

### adaptive-cognitive-memory

One local memory for Claude Code, Codex and OpenCode, shared by every project: what the agent stores in one session comes back in later sessions, on any of the three.

```bash
claude plugin install adaptive-cognitive-memory@d2a8k3u-construct
```

Codex installs it from this marketplace too. It needs a few more steps, listed in [Install on Codex](https://github.com/d2a8k3u/adaptive-cognitive-memory/blob/main/docs/install.md#codex).

Setup and docs: [d2a8k3u/adaptive-cognitive-memory](https://github.com/d2a8k3u/adaptive-cognitive-memory)

### agentic-team

Specialist agents take a feature from your request to a reviewed, documented change: you approve the plan, agents build it test first, QA checks every task and an auditor checks the result. It needs Python 3.11 or newer and git.

```bash
claude plugin install agentic-team@d2a8k3u-construct
```

Codex and OpenCode run it from a clone of its repository, as its [Install](https://github.com/d2a8k3u/agentic-team/blob/main/docs/install.md) describes.

Setup and docs: [d2a8k3u/agentic-team](https://github.com/d2a8k3u/agentic-team)

### dojo

Four commands for thinking a problem through before you build it: brainstorm options, spar until every decision is settled, spike open questions against criteria fixed in advance, and review decisions and sessions afterwards. Its lessons store and session digest need Node 22.18 or newer.

```bash
claude plugin install dojo@d2a8k3u-construct
```

Setup and docs: [d2a8k3u/dojo](https://github.com/d2a8k3u/dojo)

### slack-board

A board of your Slack messages: drafts replies in your tone of voice and sends them after your approval.

```bash
claude plugin install slack-board@d2a8k3u-construct
```

Setup and docs: [d2a8k3u/slack-board](https://github.com/d2a8k3u/slack-board)

## Updates

Claude Code does not update this marketplace in the background until you turn auto-update on for `d2a8k3u-construct` under Marketplaces in `/plugin`. To update by hand:

```bash
claude plugin marketplace update d2a8k3u-construct
claude plugin update <plugin>@d2a8k3u-construct
```

`<plugin>` is a name from [Plugins](#plugins). Start a new session to load the update.

## Feedback

Report bugs and ideas in the plugin's own repository. Open an issue here only when the marketplace itself fails, for example when a plugin does not install from `d2a8k3u-construct`.

## License

MIT, see [LICENSE](LICENSE). Each plugin carries its own license.
