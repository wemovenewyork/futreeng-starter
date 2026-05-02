# FutreEng Starter

Template repo for every new FutreEng client engagement. Two variants in one package, plus shared brand, agents, and templates.

**Maintained by:** FutreEng (Joseph Pannetta, CTO) — `hello@futreeng.com`
**GitHub org:** `wemovenewyork`

---

## Why this exists

Every new client used to start with the same 4-hour setup ritual: stack defaults, fonts, color tokens, vercel.json, .gitignore, footer copy, repo creation. This template collapses that into a 30-second clone.

It also enforces three habits that have been costing time:

1. **Don't rebuild the deploy ritual.** `npm run ship` is the only deploy command.
2. **Don't default to dark/gold/cobalt.** Every project starts with a `BRAND_AUDIT.md` that forces a distinct visual direction.
3. **Don't hand-write scope docs.** Run the intake through `_shared/agents/project-ops-agent.md`.

---

## Usage

### New client engagement

```bash
# Pick the right variant
gh repo create wemovenewyork/<client-slug>-mockup --template wemovenewyork/futreeng-starter --public
# or
gh repo create wemovenewyork/<client-slug>-app --template wemovenewyork/futreeng-starter --private

cd <client-slug>-*
./scripts/init-project.sh <client-slug> <variant>   # mockup | app
```

The init script:
- Removes the variant you didn't pick
- Renames placeholder strings (`{{CLIENT_SLUG}}`, `{{CLIENT_NAME}}`)
- Creates `BRAND_AUDIT.md` for visual direction
- Initializes git and pushes the first commit
- Optionally connects the repo to Vercel via `vercel link`

### Two variants

| Variant | When to use | Stack |
|---|---|---|
| `starter-mockup` | Pitch mockups, one-shot proposals, single-screen demos | Single-file HTML, embedded CSS/JS, vanilla |
| `starter-app` | Production apps, anything with auth/data, anything client will ask to revise | Next.js 15 (App Router), Tailwind, Supabase, shadcn/ui |

**Rule of thumb:** start in `starter-mockup` for the pitch. The moment the client says yes, port to `starter-app`. The conversion takes ~30 minutes and pays back on every revision after.

---

## Folder structure

```
futreeng-starter/
├── starter-mockup/          # Single-file HTML pitch variant
│   ├── index.html
│   ├── DEPLOY.md
│   ├── vercel.json
│   └── package.json         # holds `npm run ship`
│
├── starter-app/             # Next.js production variant
│   ├── app/
│   ├── components/
│   ├── lib/
│   ├── tailwind.config.ts
│   ├── DEPLOY.md
│   ├── vercel.json
│   └── package.json
│
├── _shared/
│   ├── brand/
│   │   ├── BRAND_AUDIT.md         # Forces a distinct visual direction per client
│   │   └── tokens.md              # FutreEng default tokens (a fallback, not a default)
│   ├── agents/
│   │   ├── project-ops-agent.md   # Intake → scope + invoice + Claude Code prompt
│   │   └── claude-code-prompt-template.md
│   └── templates/
│       ├── intake-form.md
│       ├── scope-doc.md
│       └── invoice.md
│
├── scripts/
│   ├── init-project.sh
│   └── ship.sh
│
├── .github/
│   └── workflows/
│       └── pre-deploy-check.yml
│
└── README.md
```

---

## The three forcing functions

### 1. `npm run ship`

Both variants ship with the same script. It runs `git status`, refuses if working tree is dirty, pushes to `origin main`, then triggers `vercel --prod`. No more "did I push?" Vercel branch-mismatch debugging.

### 2. `BRAND_AUDIT.md`

The init script creates this empty in every new project. The first commit is blocked by a pre-push check until the file has `## Visual direction` filled in with something other than the FutreEng default palette. This is the single biggest portfolio-range fix.

### 3. Project Ops Agent

`_shared/agents/project-ops-agent.md` is the system prompt for the Make scenario that turns a client intake form into three artifacts: scope doc, invoice, and Claude Code build prompt. Stop hand-writing them.

---

## Deploy

See `DEPLOY.md` in each variant. The short version is `npm run ship`.
