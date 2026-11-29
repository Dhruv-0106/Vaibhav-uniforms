# Vaibhav Uniform & Hosiery Centre — storefront

A responsive React + Vite storefront with an animated/3D-inspired editorial design, category filters, product photo viewer, contact details and a local catalogue editor.

## Run locally
1. Install Node.js (LTS).
2. Open this folder in VS Code or a terminal.
3. Run `npm install`
4. Run `npm run dev` and open the localhost URL printed in the terminal.
5. For a production build, run `npm run build` (output is in `dist/`).

## Publish using GitHub Pages
1. Create a GitHub repository and upload/push these project files.
2. In repository Settings → Pages, choose **GitHub Actions** as the publishing source.
3. Add the workflow below at `.github/workflows/pages.yml` (it builds Vite and deploys `dist`).
4. Commit and push. Pages will publish after the workflow finishes.

```yaml
name: Deploy Vite to GitHub Pages
on:
  push:
    branches: [main]
  workflow_dispatch:
permissions:
  contents: read
  pages: write
  id-token: write
concurrency:
  group: pages
  cancel-in-progress: true
jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-node@v4
        with:
          node-version: 22
          cache: npm
      - run: npm install
      - run: npm run build
      - uses: actions/upload-pages-artifact@v3
        with:
          path: dist
  deploy:
    environment:
      name: github-pages
      url: ${{ steps.deployment.outputs.page_url }}
    runs-on: ubuntu-latest
    needs: build
    steps:
      - uses: actions/deploy-pages@v4
        id: deployment
```

## Catalogue management / important limitations
- Use **Owner tools** on the website to add items, edit names/descriptions, assign categories and upload up to five photos per item.
- This first version saves catalogue edits and uploaded image data in the current browser's `localStorage`. It is a useful preview/editor, **not secure authentication** and does not sync to other visitors' browsers or the public GitHub website. Browser storage may also be cleared and is not intended for large image libraries.
- The two owner email addresses requested are listed in the owner tools panel, but email access is not actually enforced in this static demo.
- For a real shared owner dashboard, connect Supabase (Auth, database, Storage) and enforce access for `dhruvmutha0106@gmail.com` and `nitinmutha123@gmail.com` with database policies. Do not place private API keys in this static frontend. The GitHub Pages version alone cannot securely provide login, image uploads to shared storage, or shared catalogue updates.

## Store contact info
- Address: Patel Chowk, Barshi - 413401
- Phone: +91 93711 08104 / +91 96370 51540
- Hours: Open 10 am – 10 pm
- Map: https://maps.app.goo.gl/mLfc8J1PJyVzSrFq6
