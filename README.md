# claude-gmail-drafter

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

`inbox-triage` is a Claude Code subagent that reads your Gmail for a window you pick (default: today), groups it by what you actually need to do, and drafts replies to the messages that need one. It never sends, archives, or marks anything as read — drafts sit in Gmail Drafts until you hit send.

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

## How to use

```bash
git clone https://github.com/sanimesh96/claude-gmail-drafter.git
cd claude-gmail-drafter
./install.sh
```

Restart Claude Code. Then in any session:

```
run inbox-triage
triage my inbox for yesterday
what's in my inbox over the last 3 days
```

**You need:** [Claude Code](https://claude.com/claude-code), and the Gmail MCP connector enabled ([setup guide](https://support.anthropic.com/en/articles/11175166-getting-started-with-custom-connectors-using-remote-mcp)).

## License

MIT.
