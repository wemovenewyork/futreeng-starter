# Project Ops Agent

The canonical system prompt lives at:
`/mnt/user-data/outputs/futreeng_project_ops_agent_system_prompt.md`

(Or, eventually, in this repo. If it's not here yet, copy the canonical version in.)

## What this agent does

Takes a completed client intake form and produces three artifacts:

1. **Scope document** — client-facing, includes deliverables, timeline, what's in/out of scope, revision policy, payment terms
2. **Itemized invoice** — line items priced from the FutreEng rate card, deposit + balance structure
3. **Claude Code build prompt** — internal, paste-ready, includes visual direction forcing function

## How to run it (Make scenario, ~30 min to wire up)

```
[Trigger]   Google Form submission → row added to Google Sheet
     ↓
[Module 1]  Google Sheets — Watch Rows
     ↓
[Module 2]  HTTP — POST to Anthropic API
              - Model: claude-opus-4-7
              - System prompt: contents of project-ops-agent.md
              - User message: the intake row, formatted as a block
     ↓
[Module 3]  Parse the response — split into three sections
     ↓
[Module 4a] Google Drive — Create folder: "Clients/{{client_slug}}"
[Module 4b] Google Drive — Create doc: scope.docx
[Module 4c] Google Drive — Create doc: invoice.docx
[Module 4d] Google Drive — Create doc: claude-code-prompt.md
     ↓
[Module 5]  Gmail — Send to client (scope + invoice attached)
[Module 6]  Slack/Email — Send to Q (Claude Code prompt + folder link)
```

## When to use it

Every new client engagement. Q runs the intake call, fills the form himself or sends it to the client, and the scenario does the rest.

## When NOT to use it

- Tiny one-off jobs (under $500). Just write the invoice manually.
- Repeat clients with established scope (AUL, WMNY internal). Use the existing template.
- Anything where the visual direction is locked before intake — though the agent's BRAND_AUDIT prompt is still useful as a starting point.

## Maintenance

When the rate card changes, update the system prompt in one place. When the default stack changes, same. The agent is the single source of truth for "what does FutreEng do for clients."
