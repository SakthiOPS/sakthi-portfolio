# Sakthi Portfolio (Supabase admin)

Static site: `index.html` (all JavaScript), `style.css` (all CSS). Backend is Supabase (Auth, Postgres with RLS, Storage). No runtime dependencies; the build step only copies files and injects your publishable key.

## 1. Extract
Unzip `sakthi-portfolio-final.zip`. Add your photo as `assets/images/profile.jpg` if you want a default (or upload one later in the admin).

## 2. Configure Supabase
1. Project URL is already in `index.html` (`SB_URL`): `https://bsjadicnflbzvmblqzwg.supabase.co`.
2. Authentication > Sign In / Providers: turn **User Signups OFF**; Email provider ON, **Confirm email ON**, minimum password length **10**, **Secure password change ON**.
3. Authentication > URL Configuration: Site URL = your Vercel URL (e.g. `https://sakthi-portfolio.vercel.app`). Redirect URLs: add `https://YOUR-URL/` and `http://localhost:3000/`.
4. Authentication > SMTP: connect a provider (Brevo/Resend) so invite and reset emails are reliable.
5. SQL Editor: run `supabase/01_schema.sql`. It creates tables, RLS, the two storage buckets and seed data.
6. Authentication > Users > Add user > **Send invitation** to `natarajansakthivel9@gmail.com`. Then run `supabase/02_make_admin.sql` (must return 1 row).
7. Storage: `site-assets` is public (logo, photos, public certificates); `private-docs` is private (opened only by 60-second signed links).

Never use or share the `service_role` / `sb_secret_` key or the database password.

## 3. Environment variable
Copy `.env.example` for reference. The only variable is `SUPABASE_PUBLISHABLE_KEY` (Supabase > Project Settings > API > publishable/anon key). `npm run build` injects it into `dist/index.html`. For a quick local test you can instead paste it into `SB_KEY` in `index.html`; then don't commit that edit if the repo is public (the key is public-safe, but keep config in one place).

## 4. Run locally
- Quick: put your key in `SB_KEY`, then `npx serve .` or `python3 -m http.server 3000` and open http://localhost:3000.
- Production-like: `SUPABASE_PUBLISHABLE_KEY=your_key npm run build` then serve the `dist/` folder.
Node 18+ needed only for the build.

## 5. GitHub
```
git init && git add . && git commit -m "Portfolio"
git branch -M main
git remote add origin https://github.com/YOUR-USER/sakthi-portfolio.git
git push -u origin main
```
Use a private repo if you prefer. `.gitignore` already excludes `.env*` and `dist/`.

## 6. Deploy on Vercel
Import the repo. Vercel reads `vercel.json` (build `npm run build`, output `dist`, security headers + CSP). Add env var `SUPABASE_PUBLISHABLE_KEY` for Production and Preview, then deploy. Afterwards set the Supabase Site URL/Redirect URLs (step 2.3) to the final URL.

## 7. Admin login
1. In Supabase, re-send the invite (Users > your user > Send invitation/password recovery) after the Site URL is set.
2. Open the emailed link: you land on the site with a **Set your password** screen (min 10 characters).
3. Click **Admin** in the site footer, log in as `SakthiOPS` with that password.
4. Forgot password: Admin login > Forgot password > enter username; a reset link is emailed to the account address.
5. Change username/password: Security & Account tab (requires current password).

## Admin tabs
Overview, Website Settings (title, theme, WhatsApp numbers), Logo & NS Branding (upload/replace/delete/size/frame), Profile Photos (primary photo), Files & Documents (public files and private IDs), Contact Messages (read/unread/delete), Social Media (add/edit/enable/order/icon), Security & Account.

## Limits
- Project/education/skills text and project screenshots are edited in code (`DEF` in `index.html`), not in the dashboard.
- The Supabase JS library loads from jsDelivr (pinned 2.45.4); CSP allows only that host.
- Free Supabase projects can pause after inactivity.
