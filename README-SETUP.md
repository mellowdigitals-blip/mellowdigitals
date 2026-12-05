# Mellow Digitals Portfolio — Setup Guide

Your portfolio package includes:
- Customer-facing responsive portfolio (`index.html`)
- Admin login and demo manager (`admin.html`)
- Add / edit / publish / hide / delete demos
- Category filters and YouTube playback modal
- WhatsApp enquiry buttons
- Supabase database schema with Row Level Security
- Your uploaded Mellow Digitals logo

## Important
This package is ready to configure and deploy, but it is not live until you create/connect your own Supabase project and deploy the website. Do not put a Supabase `service_role` key in browser code.

## A. Create Supabase project (free tier)
1. Go to https://supabase.com and create a project.
2. Open Project Settings → API (or Connect) and copy the Project URL and anon/public key.
3. Open `config.js` and paste them into:
   - `SUPABASE_URL`
   - `SUPABASE_ANON_KEY`
4. Set `WHATSAPP_NUMBER` to your WhatsApp number in international format, digits only. Current default is 919391114848.

## B. Create database
1. Supabase Dashboard → SQL Editor → New query.
2. Paste all contents of `supabase-setup.sql`.
3. Run it.
4. Confirm `demos` and `admin_users` tables exist.

## C. Create your Admin account securely
1. Supabase Dashboard → Authentication → Users → Add user.
2. Create your own email/password admin account (do not share the password).
3. Copy that user's UUID.
4. In Supabase SQL Editor run (replace UUID with your real user UUID):
   `insert into public.admin_users (user_id) values ('YOUR-USER-UUID');`
5. Open `admin.html` on your deployed website and sign in.

Only user IDs manually added to `admin_users` have admin permissions. Public visitors can only read published demos.

## D. Upload demo videos
1. Upload your demo video to YouTube Studio.
2. Use Public or Unlisted visibility (Unlisted is not private; anyone with the link can forward it).
3. Copy the YouTube URL.
4. Sign in at `admin.html`.
5. Fill in title, category, video URL, optional thumbnail, resolution and description.
6. Choose Published and click Save Demo.

The gallery automatically gets the YouTube thumbnail unless you provide a custom thumbnail URL.

## E. Deploy free with Cloudflare Pages
1. Create a GitHub account at https://github.com.
2. Create a new repository, e.g. `mellow-digitals-portfolio`.
3. Upload the contents of this folder to the repository root (not the ZIP itself).
4. Go to https://pages.cloudflare.com and sign in.
5. Create a Pages project → Connect to Git → select your repository.
6. Framework preset: None. Build command: leave blank. Output directory: `/` or the repository root as the dashboard accepts.
7. Deploy. Cloudflare will provide a `*.pages.dev` URL.
8. Open the public URL and test Home, categories, video playback, WhatsApp and Admin login.

## F. Before sending to customers
- Add at least 10–15 polished demos.
- Use customer footage only with permission.
- Use 30–60 second demo reels and watermark them.
- Test the website on Android mobile data.
- Keep a backup of this folder and your demo source files.

## Troubleshooting
- "Supabase is not configured": check `config.js` and reload.
- Login fails: confirm user exists in Supabase Auth and password is correct.
- Admin can sign in but cannot save: check the user's UUID is in `admin_users`, and SQL policies were run.
- Demos do not appear publicly: confirm `published` is checked and the YouTube URL is valid.
- YouTube embed unavailable: the owner may have disabled embedding; choose an embeddable demo video.
- Free-tier limits and product plans can change. Check provider dashboards for current limits.
