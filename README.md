# Smart Road Safety & Hazard Reporting Portal

A responsive React + Vite college-project demonstration portal. Includes citizen reporting, complaint tracking, Leaflet/OpenStreetMap hazard map, safety guidelines and quiz, and a demo admin dashboard.

## Important demo-mode limitations
- Complaints and admin changes are stored in this browser's `localStorage`; they are not shared across devices or users.
- The admin login is a **demo gate only**, not secure authentication.
- Photo selection is preview-only and is not uploaded.
- Map sample coordinates are illustrative.
- Do not enter real personal information. This is not an official government service.

## Run locally
1. Install Node.js (LTS) from https://nodejs.org/
2. Extract this project and open a terminal in its folder.
3. Run `npm install`
4. Run `npm run dev`
5. Open the local URL printed by Vite.

Build for deployment: `npm run build` (output in `dist/`).

## Publish on GitHub Pages
1. Create a GitHub repository and upload these project files.
2. In repository Settings → Pages, choose **GitHub Actions** as the source.
3. Add a workflow that installs dependencies, runs `npm run build`, and publishes `dist`. For a quick static demo, use a Vite GitHub Pages workflow and set `base` in `vite.config.js` to `'/YOUR-REPOSITORY-NAME/'`.
4. This app uses browser storage and external OpenStreetMap tiles; a deployed static version does not create a shared backend.

## Supabase production upgrade
To make reports shared and secure, create a Supabase project and implement server-side authentication, database tables, and private photo storage. Never place a service-role key in frontend code. Use Row Level Security and authenticated admin roles.

A suggested SQL starting point is in `supabase/schema.sql`. It is a security-oriented scaffold, not a complete production authorization system; review and test policies before collecting real reports.

## Demo admin
Username: `admin`
Password: `roadsafety-demo`

Change/remove these demo credentials before any public deployment.
