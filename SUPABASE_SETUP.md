# Secure owner dashboard setup (Supabase)

The storefront is a static GitHub Pages site. The Owner tools panel now fails closed: until Supabase is connected, no visitor can add, rename, upload, or delete catalogue items through the website.

## 1. Create a Supabase project

Create a project at https://supabase.com/dashboard. Keep the database password private.

## 2. Create the database and storage policies

Open SQL Editor, create a new query, paste the complete contents of supabase/schema.sql, and run it. This creates:
- public.products with public read access and owner-only insert/update/delete policies;
- a public-read catalog-photos bucket whose uploads, updates and deletes are restricted to the two owner email addresses;
- the five starter catalogue rows.

The access rules are enforced by Supabase Row Level Security, not just by hiding buttons in the page.

## 3. Configure authentication

In Authentication, keep Email / Password sign-in enabled. Turn OFF public sign-ups. Confirm email is enabled.

Invite or create only these two users in Authentication → Users:
- dhruvmutha0106@gmail.com
- nitinmutha123@gmail.com

Each owner should accept their invitation and set their own password. Do not share passwords or put them in GitHub.

In Authentication → URL Configuration, set the Site URL to:
https://dhruv-0106.github.io/Vaibhav-uniforms/

Add that same exact URL to the allowed Redirect URLs list.

## 4. Connect the browser client

In Project Settings → API (or Connect), copy:
- Project URL
- Publishable key (or legacy anon/public key)

In index.html, replace:
- YOUR_SUPABASE_PROJECT_URL
- YOUR_SUPABASE_PUBLISHABLE_KEY

with those two public client values, then commit index.html to GitHub main.

Never put a secret key, service-role key, database password, or owner password in index.html, GitHub, or chat. A publishable/anon key is designed to be public; the Row Level Security policies above protect writes.

## 5. Test before using it

1. Open the live site and verify the catalogue loads.
2. Open Owner tools and sign in with each approved account.
3. Add one temporary test item and upload a photo. Confirm it appears in another browser/device after refresh.
4. Sign out. Confirm Edit, Remove, and Add controls disappear.
5. Try an unapproved account and confirm it cannot insert/update/delete rows or upload to catalog-photos.

Do not treat the dashboard as fully live until the Supabase project is connected and these tests pass.

## Notes

- Only the three allowlisted owner emails are accepted by the browser UI.
- Database and Storage Row Level Security independently enforce the same three-owner allowlist, so bypassing the UI does not grant write access.
- Public visitors can read the published catalogue and its images.
- Browser-only localStorage catalogue editing has been removed.
