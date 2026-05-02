# DEPLOY — App variant

The single source of truth for getting this app live.

## TL;DR

```bash
npm run ship
```

That runs `preship` (typecheck → lint → build) then `scripts/ship.sh` (status check → push → vercel --prod). If anything fails, fix the actual error.

## First-time setup (once per repo)

```bash
# 1. Install
npm install

# 2. Create the GitHub repo
gh repo create wemovenewyork/{{CLIENT_SLUG}}-app --private --source=. --remote=origin --push

# 3. Link to Vercel
npx vercel link

# 4. Copy env values into Vercel
# Either via dashboard (Settings → Environment Variables) or:
npx vercel env add NEXT_PUBLIC_SUPABASE_URL production
npx vercel env add NEXT_PUBLIC_SUPABASE_ANON_KEY production
npx vercel env add SUPABASE_SERVICE_ROLE_KEY production
# ... etc per .env.example

# 5. Pull env to local for dev
npx vercel env pull .env.local

# 6. Optional: custom domain
npx vercel domains add {{CLIENT_SLUG}}.com
```

After this, `npm run ship` works forever.

## Required env vars

See `.env.example`. Production values must be set in Vercel before the first deploy or the build will succeed but the runtime will throw on first DB call.

## Supabase setup (per project)

```bash
# Create the project at supabase.com → save project ref + anon key + service role
# Then locally:
npx supabase login
npx supabase link --project-ref <ref>
npx supabase db push   # runs migrations in supabase/migrations/
```

## Common bugs

| Symptom | Cause | Fix |
|---|---|---|
| Build fails on `process.env.NEXT_PUBLIC_*` undefined | env vars not set in Vercel for the build environment | Add via dashboard, redeploy |
| Auth works locally, breaks in production | `NEXT_PUBLIC_SUPABASE_URL` mismatch between envs | `vercel env ls` and verify |
| Asset hash unchanged after deploy | Code committed but not pushed | `git push origin main` |
| Site shows old content | Deploy was Preview, not Production | `npx vercel --prod` |
| Sentry source maps not uploading | `SENTRY_AUTH_TOKEN` missing in build env | Add it, redeploy |

## Promotion path

This is the production variant. There's no "next stage" to port to — iterate here. When the project grows, add migrations under `supabase/migrations/`, components under `components/`, and route handlers under `app/api/`.
