# Vaibhav Uniform & Hosiery Centre

A responsive, animated storefront for school uniforms, kidswear and fabric/hosiery collections in Barshi, Maharashtra.

## Publish
This is a self-contained static website. In GitHub, open **Settings → Pages** and select **GitHub Actions** as the source. Every push to `main` runs `.github/workflows/pages.yml` and deploys the root `index.html`.

The published address is:
https://dhruv-0106.github.io/Vaibhav-uniforms/

## Owner dashboard security
The public storefront remains viewable, but Owner tools now fail closed until Supabase is configured. The editor no longer saves catalogue changes in browser local storage.

To enable secure shared management for **dhruvmutha0106@gmail.com** and **nitinmutha123@gmail.com**, follow [SUPABASE_SETUP.md](SUPABASE_SETUP.md) and run [supabase/schema.sql](supabase/schema.sql). Supabase Row Level Security restricts product writes and image uploads to those two approved emails. Add the project's URL and publishable/anon key to the two clearly marked placeholders in index.html only after running the SQL and creating the two owner accounts.

Never commit a Supabase secret/service-role key, database password, or owner password. Do not treat owner management as fully live until the backend is connected and the cross-device and unauthorized-user tests in SUPABASE_SETUP.md pass.

## Store details
- Address: Patel Chowk, Barshi - 413401
- Phone: +91 93711 08104 / +91 96370 51540
- Hours: Open 10 am – 10 pm
- Map: https://maps.app.goo.gl/mLfc8J1PJyVzSrFq6
