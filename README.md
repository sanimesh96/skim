# claude-gmail-drafter

A Claude Code subagent that reads your unread Gmail and prepares draft replies for you to review and send. It **never** sends email — drafts sit in your Gmail Drafts folder until you hit send.

## What it does

When you ask Claude Code to "run gmail-drafter" or "draft replies to my inbox", the agent:

1. Pulls your unread INBOX threads (excludes promotions, social, updates, forums).
2. Skips automated mail — bank alerts, OTPs, security notifications, no-reply senders, marketing digests, threads you already replied to, threads that already have a draft.
3. For each remaining thread, writes a concise reply that matches the sender's tone.
4. Saves the draft to Gmail Drafts via the Gmail MCP connector. **No sending. No labels. No state changes.**
5. Returns a compact table of drafted vs skipped threads.

When it doesn't know something the sender asked, it leaves a `[TODO: ...]` placeholder rather than inventing facts.

## Prerequisites

- **[Claude Code](https://claude.com/claude-code)** installed and running.
- **Gmail MCP connector** enabled in Claude Code. See Anthropic's [custom connectors guide](https://support.anthropic.com/en/articles/11175166-getting-started-with-custom-connectors-using-remote-mcp); Gmail is one of the built-in connectors.

The agent loads Gmail tools by name (`search_threads`, `get_thread`, `list_drafts`, `create_draft`) via `ToolSearch`, so it works regardless of the specific MCP server prefix on your machine.

## Install

```bash
git clone https://github.com/sanimesh96/claude-gmail-drafter.git
cd claude-gmail-drafter
./install.sh
```

The script copies `agents/gmail-drafter.md` into `~/.claude/agents/`. Restart Claude Code so it picks up the new agent.

### Manual install

If you'd rather not run the script:

```bash
mkdir -p ~/.claude/agents
cp agents/gmail-drafter.md ~/.claude/agents/
```

## Usage

In any Claude Code session, ask:

```
run gmail-drafter
```

or

```
draft replies to my inbox, cap at 5
```

Claude Code spawns the subagent, which works through your unread inbox and reports back like:

```
| Sender              | Subject                          | Outcome             |
|---------------------|----------------------------------|---------------------|
| alice@example.com   | "Coffee Thursday?"               | draft created       |
| bob@example.com     | "Question about your Next.js"    | draft created       |
| alerts@yes.bank.in  | "Transaction Alert"              | skipped (financial) |

Drafted 2 replies across 3 threads (skipped 1).
```

Open Gmail → Drafts to review and send.

### Schedule it

Run it on a cron via Claude Code's `/schedule` skill:

```
/schedule daily at 8am: run gmail-drafter
```

## Safety guarantees

The agent has hard rules baked into its system prompt:

- **Never sends.** Only `create_draft`. If a `send_message` tool exists, it ignores it.
- **Never modifies thread state** — no labeling, archiving, or marking as read.
- **Refuses to draft for:** OTPs, password resets, security alerts, financial confirmations, legal notices, anything phishing-shaped.
- **One draft per thread max** — if a draft already exists, it skips.
- **No invented facts** — uses `[TODO: ...]` placeholders for things only you can answer.

## Customizing

The agent is a single markdown file: [`agents/gmail-drafter.md`](agents/gmail-drafter.md). Edit it to:

- Change the default search query (e.g. only a specific label).
- Adjust the drafting tone or signature.
- Tighten or loosen the skip rules.

After editing, run `./install.sh` again (or just re-copy the file) and restart Claude Code.

## How it works under the hood

Claude Code subagents are markdown files in `~/.claude/agents/` (user-level) or `<project>/.claude/agents/` (project-level). The frontmatter declares the agent's name, description, and model; the body is the system prompt the agent runs with.

This agent inherits all of the parent session's tools, but only actually uses the Gmail MCP tools at runtime — discovered dynamically via `ToolSearch` so it doesn't hardcode any server prefix.

## License

MIT — see [LICENSE](LICENSE).
