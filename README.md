# Skim

```
Inbox Digest — today (32 emails)

🔴 Needs your reply (2) — drafts saved to Gmail Drafts
   Niranjan — "Coffee?"          → reply drafted
   Alex — "Pricing question"     → reply drafted

🟠 Action required (2)
   ICICI Bank — Credit card expires Jun 26
   GitHub — 3 Dependabot alerts on flytbase-backend

🔵 FYI (3) · 💰 Transactions (9) · 🗑️ Skipped marketing (16)

Drafted 2 replies. Open Gmail → Drafts.
```

**That's your inbox in 30 seconds.** Triaged, sorted, replies pre-written.

Skim is a Claude Code subagent that reads your Gmail for a window you pick (default: today), groups it by what you actually need to do, and drafts replies to the messages that need one. It never sends, archives, or marks anything as read — drafts sit in Gmail Drafts until you hit send.

## The drafts look like you wrote them

Tone-matched, signed with your first name, with `[TODO: ...]` placeholders where it can't speak for you:

> Yeah, sounds good! [TODO: confirm which day works for you this week] — let me know what time works on your end.
>
> Satwik

No "Thank you for reaching out". No fake signature block. No invented dates or commitments.

## What goes where

| Bucket | What's in it |
|---|---|
| 🔴 Needs your reply | A real person asking a real question. Reply drafted. |
| 🟠 Action required | Bills, deadlines, security alerts, PR reviews. Deadline extracted if mentioned. |
| 🔵 FYI | Worth knowing, no action. |
| 💰 Transactions | Bank/card alerts, collapsed to one line each. |
| 🚨 Possible phishing | Sender mismatch + money ask. Flagged, never auto-replied. |
| 🗑️ Skipped marketing | Counted, not summarized. |

## Install

One line, from anywhere — works in a fresh terminal or pasted into an LLM agent:

```bash
curl -fsSL https://raw.githubusercontent.com/sanimesh96/skim/main/install.sh | bash
```

Or clone it if you want to fork or customize:

```bash
git clone https://github.com/sanimesh96/skim.git && cd skim && ./install.sh
```

The installer is non-interactive — it backs up any existing `~/.claude/agents/skim.md` to `skim.md.bak` and writes the new one. Restart Claude Code so it picks up the new agent.

**You need:** [Claude Code](https://claude.com/claude-code), and the Gmail MCP connector enabled ([setup guide](https://support.anthropic.com/en/articles/11175166-getting-started-with-custom-connectors-using-remote-mcp)).

## Activate

In any Claude Code session, just say what you want. Three ways to call it:

**1. The default morning skim**
```
run skim
```
Pulls everything that arrived in the last 24 hours. Use this every morning.

**2. Catch up after a few days off**
```
skim my inbox for the last 3 days
```
Accepts any window: `yesterday`, `last N days`, `this week`, or a date range like `from May 20 to May 24`.

**3. Just ask, conversationally**
```
what's in my inbox today?
```
The agent picks up on natural phrasing. Same result as `run skim`.

Each run takes ~30 seconds and writes drafts directly into Gmail Drafts — open Gmail to review and send.

## License

MIT.
