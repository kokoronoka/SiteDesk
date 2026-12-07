# Site Desk

Private dashboard for every website I build: quick links (Cloudflare, SiteGround, WP admin, repo), renewal reminders, monthly client invoices and payment records.

Static HTML + Supabase (database + login). Hosted on GitHub Pages.

## Files

| File | What it is |
|---|---|
| `index.html` | The whole app |
| `config.js` | Your Supabase URL and anon key |
| `schema.sql` | Database table + security rules |
| `site-desk-backup.json` | Starter data (my sites + sample billing) to import |

## Setup (about 10 minutes)

### 1. Supabase
1. Create a project at supabase.com (free tier is fine; pick the Singapore region).
2. **SQL Editor → New query**, paste `schema.sql`, click **Run**. If the app later says "permission denied for table docs", run only this line: `grant select, insert, update, delete on public.docs to authenticated;`
3. **Authentication → Users → Add user → Create new user**: your email + a strong password. Tick "Auto confirm user".
4. **Turn off public sign-ups**: Authentication → Sign In / Providers → switch off **Allow new users to sign up**. This stops anyone else from creating an account.
5. **Project Settings → API**: copy the **Project URL** and the **anon public** key into `config.js`.

### 2. Run it locally (VS Code)
Install the **Live Server** extension, right-click `index.html` → **Open with Live Server**, and sign in.
Then **Backup → Import backup…** and choose `site-desk-backup.json` to load your sites.

### 3. Host on GitHub Pages
```bash
git init
git add .
git commit -m "Site Desk"
git branch -M main
git remote add origin https://github.com/<your-username>/site-desk.git
git push -u origin main
```
On GitHub: **Settings → Pages → Build and deployment → Deploy from a branch → `main` / root → Save**. The site appears at `https://<your-username>.github.io/site-desk/` after a minute.

In Supabase, add that URL under **Authentication → URL Configuration → Site URL**.

## Security notes
- The anon key in `config.js` is meant to be public. Your data is protected by Row Level Security plus your login, so the repo can be public.
- Never commit the `service_role` key.
- A free GitHub account needs a public repo for Pages. If you'd rather keep the code private, host the same files on Cloudflare Pages instead.
- Free Supabase projects pause after a week with no activity. Open the dashboard now and then, or restore it from the Supabase dashboard.
- Use **Backup → Download backup** now and then to keep a copy of your records.

## Using it
- **Sites**: sites are grouped into **My own sites** and **Customer sites**. Use the Add button in each group, or change **Site type** when editing. A site with no type saved counts as a customer site if it has a client, otherwise as your own. Add each site with its hosting, status and renewal dates. Put your Cloudflare account ID in Settings (the 32-character code in your dashboard URL) and the Cloudflare button opens each domain's zone directly.
- **Income**: money received per month and year. Paid invoices are counted as customer income on the day they were paid. Use **Add income** for what your own sites earn (sales, ads, affiliate and so on). Don't add customer payments there, or they count twice.
- **Quotes and invoices**: first fill in your business and bank details in **Settings**, and each client's billing address. Create a quotation from **Quotes** or from a client's **Quote** button, add line items, then **View → Print or save PDF**. **Make invoice** turns an accepted quotation into an invoice. Every invoice, including the monthly ones, gets a number (INV-2026-001) and a **View** button in Billing. **WhatsApp message** writes the text to send with the PDF.
- **Document design**: quotations and invoices share a coloured header with your business name and initials. Pick the colour with **Document colour** in Settings, and add a **Logo image link** (an https link to a PNG or SVG) to show your logo instead of the initials.
- **Quotation sections**: the quotation form is split into sections (summary, what's included, price with normal and your price, monthly plan, optional extras, timeline, content needed, terms, acceptance). Lists take one item per line; text before a colon prints in bold. Text can use `{total}`, `{deposit}`, `{balance}`, `{depositPct}`, `{monthly}`, `{client}`, `{project}`, `{bank}` and `{validUntil}`, which fill in from the quotation and Settings. **Save as my template** makes new quotations start with your own wording. With a deposit %, the Quotes tab offers **Deposit invoice** and then **Balance invoice**.
- **Comparison table**: tick **Show a comparison table** on a quotation to add a package comparison (for example Basic, Standard, Premium) with features, ticks and prices, and mark one as recommended. Switch it on or off from the quotation's view with **Comparison table: On/Off**. **Use as default** makes new quotations start with the same table.
- **Billing**: give clients a monthly fee, then press **Create this month's invoices** each month. Use **Mark paid** to record the date, method and reference, and **Remind** to send a WhatsApp reminder.
- **Clients**: shows total paid and outstanding for each client, with full payment history.
