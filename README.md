# claude-gmail-drafter

A Claude Code subagent that triages your Gmail inbox — categorizes today's email by what you actually need to do, and drafts replies only for messages that need one. It **never** sends. Drafts sit in Gmail Drafts until you review and send them.

## What you get

When you say "run inbox-triage", you get a digest like this:

```
## Inbox Digest — today (12 emails)

### 🔴 Needs your reply (2)  ← drafts created in Gmail Drafts
- Niranjan Pradhan — "Coffee?" — Wants to meet this week. → draft saved
- Alex Chen — "Pricing question" — Asking about marketing module tier. → draft saved

### 🟠 Action required (1)
- ICICI Bank — Credit card on file expires June 26. Update before then.

### 🔵 FYI (3)
- Vercel — 2FA successfully enabled
- AWS — Free tier credits used: 47%
- GitHub — Niranjan invited you to repo X

### 💰 Transactions (4)
- ICICI: ₹2,450 on card ending 4321 (May 26)
- YES BANK: ₹890 on card ending 1234 (May 26)
- ...

### 🗑️ Skipped (2)
2 marketing/automated emails — no summary.

Drafted 2 replies. Open Gmail → Drafts to review and send.
```

## How the categorization works

| Bucket | What goes here |
|---|---|
| 🔴 **Needs your reply** | Human emails with an explicit ask — questions, meeting requests, decisions needed, info requests. Drafts a reply. |
| 🟠 **Action required** | Something to do that isn't replying — bills due, cards expiring, GitHub review requests, Linear assignments. Deadlines extracted. |
| 🔵 **FYI** | Worth knowing, no action — security notifications, service status, account changes you initiated. |
| 💰 **Transactions** | Bank/card alerts. Collapsed to one line each with amount + last-4. |
| 🚨 **Possible phishing** | Sender mismatch, urgency + money asks, unexpected password resets. Flagged for manual verification. No drafts. |
| 🗑️ **Skipped** | Marketing, promotional digests, recruiter spam, webinar invites. One-line count. |

## Drafting rules

For 🔴 needs-reply only. Each draft:
- Matches the sender's tone (formal ↔ casual)
- Addresses the actual ask — no "thanks for reaching out" filler
- Uses `[TODO: ...]` placeholders for anything only you can confirm (dates, prices, decisions)
- Signs with your first name only — no fake signature block
- Stays short (2–5 sentences)
- Saved via `create_draft` with `replyToMessageId` so it threads correctly in Gmail

## Prerequisites

- **[Claude Code](https://claude.com/claude-code)** installed and running.
- **Gmail MCP connector** enabled. See Anthropic's [custom connectors guide](https://support.anthropic.com/en/articles/11175166-getting-started-with-custom-connectors-using-remote-mcp); Gmail is one of the built-in connectors.

The agent loads Gmail tools by name (`search_threads`, `get_thread`, `list_drafts`, `create_draft`) via `ToolSearch`, so it works regardless of the specific MCP server prefix on your machine.

## Install

```bash
git clone https://github.com/sanimesh96/claude-gmail-drafter.git
cd claude-gmail-drafter
./install.sh
```

The script copies `agents/inbox-triage.md` into `~/.claude/agents/`. Restart Claude Code so it picks up the new agent.

### Manual install

```bash
mkdir -p ~/.claude/agents
cp agents/inbox-triage.md ~/.claude/agents/
```

## Usage

In any Claude Code session:

```
run inbox-triage
```

```
triage my inbox for yesterday
```

```
what's in my inbox over the last 3 days
```

The agent parses the time window from your prompt. Defaults to "today" (last 24h).

### Schedule it

Run it every morning via Claude Code's `/schedule` skill:

```
/schedule daily at 8am: run inbox-triage
```

You'll get the digest in your morning Claude Code session, with replies pre-drafted.

## Safety guarantees

Baked into the agent's system prompt:

- **Never sends.** Only `create_draft`. If a `send_message` tool exists, it's ignored.
- **Never modifies thread state** — no labeling, archiving, marking-as-read, starring.
- **Refuses to draft for:** OTPs, password resets, security alerts, financial confirmations, legal notices, phishing-shaped emails. These go into 🔵 FYI or 🚨 Possible phishing instead.
- **One draft per thread max** — if a draft already exists on a thread, it's skipped.
- **No invented facts** — `[TODO: ...]` placeholders for anything that needs your confirmation.
- **Capped at 50 threads per run** — for larger backlogs, narrow your window.

## Customizing

The agent is a single markdown file: [`agents/inbox-triage.md`](agents/inbox-triage.md). Common edits:

- **Change default search query** — e.g. only a specific label, or include promotions.
- **Add VIP senders** — give the agent a list of important senders that always go in 🔴 even without an explicit ask.
- **Adjust drafting tone** — make all drafts more formal, or always include a "Sent from my phone" signature.
- **Add new buckets** — e.g. a "🎟️ Calendar" bucket for invites with auto-extracted times.

After editing, re-run `./install.sh` (or re-copy the file) and restart Claude Code.

## How it works under the hood

Claude Code subagents are markdown files in `~/.claude/agents/`. The frontmatter declares the agent's name, description, and model; the body is the system prompt the agent runs with.

This agent uses snippets from `search_threads` for first-pass categorization (token-efficient), and only calls `get_thread` for full content on threads it's going to draft a reply for. The MCP server prefix is discovered at runtime via `ToolSearch`, so the same agent file works on any machine where the Gmail connector is enabled.

## License

MIT — see [LICENSE](LICENSE).
