# Moving xiaolinshi.info off Wix: step-by-step

**Good news: you already own the domain.** A public lookup (Nov 2026) shows:

| | |
|---|---|
| Domain | `xiaolinshi.info` |
| Registered | Jan 6, 2022 |
| Paid through | **Jan 6, 2028** |
| Registrar | Network Solutions (sold to you through Wix) |
| DNS (where it points) | Wix (`ns12.wixdns.net`, `ns13.wixdns.net`) |
| Transfer lock | On (normal default) |

So you do **not** need to buy a domain. You need to (1) put the new site online, (2) point the domain at it, then (3) leave Wix safely.

> ⚠️ **The one rule:** do **not** delete your Wix *account* until the domain has been transferred away from Wix (Part 4). Deleting the *site* or cancelling the Premium plan is fine once the new site works. The domain is a separate item in your Wix account, and losing access to the account can mean losing the domain.

The order matters. Follow the parts top to bottom.

---

## Part 1: Save your files from Wix (5 minutes, do this first)

✅ **Done (Nov 27, 2026):** your photo and all 23 evaluation PDFs were copied into `images/` and `files/`. The script is kept in `tools/` in case you ever need to run it again; it ends with `Done: 24 downloaded, 0 failed.`

Also, while you can still log in to Wix, **copy the text from your members-only Learning Lab pages** (Statistics I, Statistics II, Statistics: Straight Knowledge, Applied Econometrics, Time Series Analysis, Enrollment). Those couldn't be copied automatically. Paste them into `learning-lab.html` where it says `[Add course description]`, or send them to Claude to add.

---

## Part 2: Put the site online with GitHub Pages (free, about 15 minutes)

✅ **Done (Nov 27, 2026):** the site is live at <https://lizshi96-alt.github.io>, published from the repository <https://github.com/lizshi96-alt/lizshi96-alt.github.io> (GitHub account `lizshi96-alt`). In the steps below, USERNAME means `lizshi96-alt`. Steps 1–5 are kept only for reference.

> The `CNAME` file was removed for now so the site can be checked at the github.io address. In Part 3, step 7, setting the custom domain in GitHub adds it back automatically.

GitHub Pages hosts simple websites like this one for free, with HTTPS.

1. **Create a GitHub account** at <https://github.com/signup>. Pick your username carefully: your backup address will be `USERNAME.github.io`.
2. **Create a repository:** click **+** (top right) → **New repository**.
   - Name: `USERNAME.github.io` (replace USERNAME with your actual username)
   - Visibility: **Public**
   - Click **Create repository**.
3. **Upload the files:** on the new repository page, click **uploading an existing file**. Open this `website` folder in File Explorer, select everything **except** the `.claude` folder, and drag it into the browser. Wait for the upload to finish, then click **Commit changes**.
   - The upload must include `index.html`, all the other `.html` files, and the `css`, `js`, `images`, and `files` folders, plus the `CNAME` file.
4. **Turn on Pages:** go to **Settings** → **Pages**. Under *Build and deployment*, set Source to **Deploy from a branch**, Branch to **main** and **/ (root)**, then click **Save**.
5. Wait 1–2 minutes, then visit `https://USERNAME.github.io`. Your site should be live. **Check every page before going further.**

> The `CNAME` file in this folder already tells GitHub that the site's real address is `www.xiaolinshi.info`. Until Part 3 is done, GitHub may show a DNS warning. That's expected.

---

## Part 3: Point xiaolinshi.info at the new site (10 minutes + waiting)

This changes the domain's DNS settings, its "address book entry", so visitors go to GitHub instead of Wix. You'll do this inside Wix, since that's where the domain is managed right now.

1. Log in to Wix → click your profile (top right) → **Domains**.
2. If `xiaolinshi.info` is connected to your Wix site, click **⋯** next to it → **Disconnect from site** (wording may differ slightly).
3. Click **⋯** → **Manage DNS Records**.
4. In the **A (Host)** section, for the root host (`xiaolinshi.info`, sometimes shown as `@`), **delete the existing Wix A records** and add these four, one per line:

   ```
   185.199.108.153
   185.199.109.153
   185.199.110.153
   185.199.111.153
   ```

5. In the **CNAME (Aliases)** section, set host **`www`** to point to **`USERNAME.github.io`** (your GitHub username). Edit the existing `www` entry if there is one.
6. **Save.** Leave the MX (email) records alone.
7. Back in GitHub (<https://github.com/lizshi96-alt/lizshi96-alt.github.io/settings/pages>): under **Custom domain**, type `www.xiaolinshi.info` and click **Save**. Or just ask Claude to do it. Wait until the DNS check shows a green tick. This can take from 10 minutes up to 24 hours. Then tick **Enforce HTTPS**.

Now both `xiaolinshi.info` and `www.xiaolinshi.info` open your new site. 🎉

---

## Part 4: Move the domain out of Wix (recommended, about a week, mostly waiting)

Once you leave Wix you'll want the domain somewhere you control directly. Good low-cost registrars: **Cloudflare Registrar** (charges cost price, no markup) or **Porkbun**. Steps for Cloudflare:

1. Create a free account at <https://dash.cloudflare.com/sign-up> → **Add a domain** → enter `xiaolinshi.info` → choose the **Free** plan.
2. Cloudflare scans your current DNS records. **Check that it found the four GitHub A records and the `www` CNAME from Part 3.** Add any that are missing.
3. Cloudflare gives you two nameservers. In Wix → Domains → `xiaolinshi.info` → **Advanced** → **Change nameservers**, replace the Wix nameservers with Cloudflare's. Wait until Cloudflare says the domain is **Active** (a few hours).
4. In Wix → Domains → **⋯** → **Transfer away from Wix**. This unlocks the domain and gives you an **authorization (EPP) code**. It's often emailed to you.
5. In Cloudflare → **Domain Registration** → **Transfer Domains** → select `xiaolinshi.info`, paste the code, and pay. (A transfer adds one year to your registration, so it isn't wasted money.)
6. Approve any confirmation emails. Transfers finish in about 5–7 days. The website keeps working the whole time.
7. When Cloudflare shows the domain as registered with them, **then** you can cancel anything left at Wix or delete the Wix account.

---

## Part 5: Shut down Wix (after Part 3 works)

- **Cancel the Premium plan:** Wix → **Subscriptions** → cancel, or turn off auto-renew.
- **Delete the site:** only after the new site loads at `xiaolinshi.info`.
- **Delete the Wix account:** only after Part 4 is complete.

---

## Updating your site later

- **Edit text:** open the `.html` file in any text editor (Notepad works; the free [VS Code](https://code.visualstudio.com/) is nicer) and change the words between the tags.
- **Publish the change:** in your GitHub repository, open the file → ✏️ pencil icon → edit → **Commit changes**. Or upload the new version of the file. The live site updates in about a minute.
- **Preview locally first:** double-click `index.html`, or run `python -m http.server 8000` in this folder and visit <http://localhost:8000>.
- **Change colors:** edit the values at the top of `css/style.css` (`--accent` is the crimson).

## What's in this folder

| File | Page |
|---|---|
| `index.html` | About me, Explore cards, contact |
| `teaching.html` | Courses at Northeastern and Bentley |
| `evaluations.html` | TRACE and SETS evaluations and student comments (PDFs in `files/`) |
| `learning-lab.html` | Learning Lab International: online courses, pricing plans, YouTube |
| `lecture-notes.html` | Lecture Notes for Online Teaching, Dec 2023 (15 PDFs in `files/lecture-notes/`); not in the menu, linked from Learning Lab |
| `advising.html` | Research Advisory |
| `study-abroad.html` | Dialogue of Civilizations: Study Abroad in China |
| `CNAME` | Tells GitHub Pages your domain. Don't delete it. |
| `tools/download-from-wix.ps1` | One-time script that copies files from Wix |
