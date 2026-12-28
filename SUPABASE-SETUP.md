# Enable email login and cloud sync

This website uses Supabase Auth + a Supabase Postgres table. GitHub Pages hosts the static website; Supabase handles accounts and cloud data.

## 1. Create a Supabase project
1. Go to https://supabase.com and create a project.
2. In the project dashboard, open **Project Settings → API** (or **Data API / API Keys**, depending on the dashboard version).
3. Copy the **Project URL** and the **anon / publishable public key**.

## 2. Create the progress table
1. Open **SQL Editor** in Supabase.
2. Open the included `supabase-setup.sql` file.
3. Paste its contents into a new SQL query and run it.
4. This creates a table with Row Level Security (RLS). Each user can access only their own row.

## 3. Configure the website
1. Open `index.html` in a text editor.
2. Find:
   - `PASTE_YOUR_SUPABASE_PROJECT_URL_HERE`
   - `PASTE_YOUR_SUPABASE_ANON_KEY_HERE`
3. Replace them with your Project URL and anon/public key.
4. Save and commit the updated file to GitHub.

The anon/publishable key is designed for browser use when RLS is correctly enabled. **Never paste a `service_role` or secret key into `index.html` or any public GitHub repository.**

## 4. Configure email authentication
1. In Supabase, open **Authentication → Providers → Email** and ensure Email is enabled.
2. Set your site's URL under **Authentication → URL Configuration → Site URL** to your GitHub Pages URL, for example `https://YOUR-USERNAME.github.io/YOUR-REPOSITORY/`.
3. Add that same URL under **Redirect URLs**. Also add your local preview URL if you test locally.
4. For production-quality email delivery, configure a custom SMTP provider in Supabase. The default email service is intended for testing and has sending limits.
5. Customize the email confirmation and password reset templates if desired.

## 5. Publish with GitHub Pages
1. Push `index.html`, `supabase-setup.sql`, and this guide to your repository.
2. In GitHub, open **Settings → Pages**.
3. Select **Deploy from a branch**, branch `main`, folder `/ (root)`, then save.
4. Open the published URL and create an account.
5. Confirm your email, then sign in.

## Data and privacy
- Progress is saved to the signed-in user's Supabase row and can be loaded on another device after login.
- Row Level Security ensures users cannot read or modify another user's progress through the website.
- A local browser copy is also retained as a convenience.
- Clearing browser storage does not delete the cloud copy.
- Keep your Supabase project credentials private where appropriate; the anon/public key is expected to be present in this static frontend, but RLS policies are essential.
- This starter does not include social login, multi-factor authentication, or an admin dashboard.
