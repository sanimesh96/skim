# claude-gmail-drafter

A Claude Code subagent that triages your Gmail inbox and pre-drafts replies to the messages that actually need one. Never sends.

## Why

Your inbox mixes things that need attention with things that don't. A friend's question gets buried under bank alerts. A bill due next week looks like a routine receipt. A Dependabot security warning sits next to recruiter spam.

`inbox-triage` reads your mail for a window you choose (default: today), groups it by what you actually need to do, and writes draft replies for messages that need a human response. You scan one digest, review pre-written drafts, and clear your inbox.

You stay in control — nothing is sent, archived, labeled, or marked as read.

## What you get

```
## Inbox Digest — today (12 emails)

### 🔴 Needs your reply (2)  ← drafts created in Gmail Drafts
- Niranjan Pradhan — "Coffee?" — Wants to meet this week. → draft saved
- Alex Chen — "Pricing question" — Asking about marketing tier. → draft saved

### 🟠 Action required (1)
- ICICI Bank — Credit card expires June 26. Update before then.

### 🔵 FYI (3)
- Vercel — 2FA enabled
- AWS — Free tier credits used: 47%
- GitHub — Niranjan invited you to repo X

### 💰 Transactions (4)
- 4 bank alerts — ₹2,450, ₹890, ₹120, ₹3,400 (collapsed)

### 🗑️ Skipped (2)
2 marketing/automated emails — no summary.

Drafted 2 replies. Open Gmail → Drafts to review and send.
```

## How to use

**Prerequisites**
- [Claude Code](https://claude.com/claude-code) installed.
- Gmail MCP connector enabled. See Anthropic's [custom connectors guide](https://support.anthropic.com/en/articles/11175166-getting-started-with-custom-connectors-using-remote-mcp).

**Install**

```bash
git clone https://github.com/sanimesh96/claude-gmail-drafter.git
cd claude-gmail-drafter
./install.sh
```

Restart Claude Code so it picks up the new agent.

**Run**

```
run inbox-triage
triage my inbox for yesterday
what's in my inbox over the last 3 days
```

## License

MIT — see [LICENSE](LICENSE).
