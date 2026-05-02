# DEPLOY — Mockup variant

The single source of truth for getting this mockup live. If you find yourself doing more than what's on this page, stop and update this page.

## TL;DR

```bash
npm run ship
```

That runs `scripts/ship.sh`, which:

1. Verifies the working tree is clean (`git status`)
2. Confirms local `main` matches `origin/main` after push
3. Pushes to `origin main`
4. Triggers `vercel --prod`
5. Prints the live URL

If `npm run ship` fails, fix the actual error. Don't restart from step one of a manual checklist.

## First-time setup (once per repo)

```bash
# 1. Create the GitHub repo (if init-project.sh didn't already)
gh repo create wemovenewyork/{{CLIENT_SLUG}}-mockup --public --source=. --remote=origin --push

# 2. Link to Vercel (interactive, picks up vercel.json)
npx vercel link

# 3. Add custom domain (if applicable)
npx vercel domains add {{CLIENT_SLUG}}.com
```

After this, `npm run ship` works forever.

## Custom domain

If the client provides a domain:

```bash
npx vercel domains add <domain>
# Then set DNS at the registrar:
#   A     @    76.76.21.21
#   CNAME www  cname.vercel-dns.com
```

If domain is via GoDaddy and you have the GoDaddy MCP connected, Claude can update DNS records directly.

## Common bugs

| Symptom | Cause | Fix |
|---|---|---|
| Asset hash unchanged after deploy | Code committed locally but not pushed | `git push origin main` |
| Site shows old content | Deployment was a Preview, not Production | `npx vercel --prod` |
| 404 on subpath | `cleanUrls: true` confused by missing `index.html` | Add `index.html` to that subpath |
| Build "succeeded" but no changes | Empty commit | `git log -1 --stat` to verify |

## Promotion to starter-app

The moment the client says yes to this mockup, **stop iterating in this file.** Port to `starter-app`. Roughly 30 minutes:

1. Spin up `starter-app` in a new repo: `<client-slug>-app`
2. Copy the design tokens from this file's `:root` into `app/globals.css`
3. Break each `<section>` into its own React component under `components/`
4. Move `<head>` metadata into `app/layout.tsx`
5. Deploy with `npm run ship`

Single-file revisions get expensive after the second round. Component revisions stay cheap forever.
