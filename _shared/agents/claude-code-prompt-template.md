# Claude Code Build Prompt — {{CLIENT_NAME}}

Paste this into Claude Code from the project root after `init-project.sh` runs and `BRAND_AUDIT.md` is filled in.

---

## Project context

- **Client:** {{CLIENT_NAME}}
- **Project type:** [mockup | app | pwa | shopify-theme | other]
- **Repo:** `wemovenewyork/{{CLIENT_SLUG}}-{{VARIANT}}`
- **Variant:** [starter-mockup | starter-app]
- **Vercel deploy:** [yes | no]
- **Custom domain:** [domain or "TBD"]
- **Stack:** [confirm or override defaults — Next.js 15 App Router, Tailwind, Supabase, shadcn/ui]

## Visual direction (from BRAND_AUDIT.md)

- **Direction:** [editorial | brutalist | warm-organic | etc.]
- **Palette:**
  - `--bg`:
  - `--ink`:
  - `--accent`:
  - (full palette in `_shared/brand/BRAND_AUDIT.md`)
- **Type:**
  - Display:
  - Body:
- **Reference images:** [drop links / paste descriptions]

> [VISUAL DIRECTION — confirm before building. This must be DISTINCT from the last 2 FutreEng client builds.]

## Feature list

Implementation tasks, written specifically. Replace placeholders.

1. [Feature 1 — be specific. Not "user auth" but "Supabase Auth with email magic link, session via @supabase/ssr, protected routes under /app/* via middleware"]
2. [Feature 2]
3. [Feature 3]
4. ...

## Page / screen list

| Path | Purpose | Key elements |
|---|---|---|
| `/` | Landing page | Hero, services, contact CTA |
| | | |
| | | |

## Data model

(Skip if static site.) Plain-language description of the Supabase tables. Claude Code will write the SQL.

- **{{table_1}}** — [purpose, key fields, relationships]
- **{{table_2}}** — [purpose, key fields, relationships]

RLS rules:
- [e.g. "anon can read published rows only; authenticated users can read their own profile; admin role can write everything"]

## Build instructions

1. Read `BRAND_AUDIT.md` and translate palette/type into `app/globals.css` `:root` block.
2. Build pages in the order listed above.
3. Use Tailwind exclusively for styling — no CSS modules, no styled-components.
4. Components go in `components/`, route handlers in `app/api/`.
5. After each feature is working, commit with a descriptive message.
6. Do NOT touch deployment until the feature list is complete.
7. When complete, report back with: list of files created, any decisions made under ambiguity, anything skipped.

## Constraints

- Mobile-first responsive — design at 375px first, then 768px, then 1280px.
- All API keys via Vercel env vars, never hardcoded.
- Anthropic API calls via serverless route handlers, never from client-side fetch.
- Accessibility: every interactive element keyboard-reachable, all images have alt text, color contrast ≥ AA.
- No browser storage APIs (localStorage/sessionStorage) in any artifact context.

## Out of scope (do NOT build unless explicitly added)

- [Feature ruled out 1]
- [Feature ruled out 2]

## Done definition

- [ ] All features in the list are functional
- [ ] `npm run typecheck` passes with zero errors
- [ ] `npm run build` passes with zero errors
- [ ] Mobile + desktop both work in Chrome and Safari
- [ ] BRAND_AUDIT direction is reflected in the actual UI
