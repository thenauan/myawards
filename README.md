> 🇧🇷 **Português:** [Leia este README em Português](README.pt-BR.md)

# 🏆 MyAwards

✨ **Run your own awards, from scratch and for free.** Your friends nominate and vote from their phones, you tally everything in an admin panel and, on the big night, you reveal the winners in a real ceremony, with envelopes, music, photos and videos.

Award whatever you like: movies, TV, music, games, books, your family, your class, your office… The categories, rules, name, brand and icon are all yours.

⬇️ **[Download MyAwards](https://github.com/thenauan/myawards/releases/latest/download/MyAwards.zip)**

> 🎬 **Want to look around first?** Unzip it and double-click `open-site.bat` (on Mac or Linux: open a terminal in the folder, run `node scripts/serve.mjs 5501` and go to `http://localhost:5501`). Tap **Abrir demonstração** (open demo): the data is sample data and stays in your browser, so play around freely.

> 🌎 The app speaks **English and Portuguese**: each device picks its language (it follows the browser by default, and can be changed in the menu). The installers are in English; only the code comments are in Portuguese.

## 🎟️ For voters

- 🗳️ **Nominations:** everyone nominates their favorites in each category, in order of preference.
- 📋 **Shortlist (optional):** a phase between nominations and the final vote, where the people you invite pick their favorites from a longer list.
- ⭐ **Voting:** once the finalists are set, everyone votes for who should win.
- 🎲 **Betting pool:** guess who will take each award and compete for the podium of best guessers.
- 🎬 **Ceremony:** at the party, the winners are revealed live, category by category.

Voters sign in with just their e-mail and a PIN, no account needed. Works on phones and computers. 📱💻

## 🎁 For the organizer

- 🧭 **Guided first setup:** the first time you open the panel, a step-by-step asks for the name, brand, award template (with ready-made categories) and dates. Everything can be changed later.
- 🧮 **Automatic tally:** ranked-choice or most-mentioned for nominations; most votes or ranking for the final vote. Ties are yours to decide.
- 👥 **Who votes:** add phases (like a shortlist), group voters into panels (a jury, for example) with a personal invite code each, and choose who votes in each phase and category: everyone, some panels or chosen people. The database enforces it, so nobody can vote where they are not allowed.
- 🎨 **Your own identity:** name, brand, icon, theme colors, categories and the rules of each one.
- 📺 **Live presentation:** ceremony screens with photos, videos, music and narration. The voice can be AI-generated, recorded with your microphone or uploaded.
- 📣 **Promotion:** invitation, phase openings, nominees, winners and the betting-pool podium as ready-to-post story images, plus printable envelope cards.
- 📴 **Works offline** for the panel and the presentation: only voting needs a connection.
- 📲 **Installable as an app** on computers, Android and iPhone.
- 🪶 **Lite mode** for simpler devices.
- 💸 **Free:** the site runs on GitHub Pages and the data on Supabase, both on their free plans.

## 🚀 Putting your awards online

It takes about 15 minutes. You'll need a computer (Windows, Mac or Linux) and two free accounts: **Supabase** (where the votes are stored) and **GitHub** (where the site lives).

### 1. Download and prepare
1. Download **[MyAwards.zip](https://github.com/thenauan/myawards/releases/latest/download/MyAwards.zip)** and unzip it (on Windows: right-click → **Extract All**).
2. Install **[Node.js](https://nodejs.org)** (the **LTS** button; just click Next until it's done) and **[Git](https://git-scm.com/downloads)** (also just Next).

### 2. Get the two keys
The installer will ask for both; keep these pages open.
- 🗄️ **Supabase:** sign up at [supabase.com](https://supabase.com) and open [Account → Access Tokens](https://supabase.com/dashboard/account/tokens). Click **Generate new token**, give it any name and copy the key (it starts with `sbp_`).
- 🐙 **GitHub:** sign up at [github.com](https://github.com) and open [github.com/settings/tokens/new](https://github.com/settings/tokens/new). Under *Note* type `installer`; under *Expiration* choose **7 days**; tick **repo** and **workflow**; click **Generate token** at the bottom of the page and copy the key (it starts with `ghp_`).

### 3. Run the installer
In the unzipped folder:
- **Windows:** double-click `go-live.bat`.
- **Mac:** double-click `go-live.command`. If the Mac won't open it: right-click → **Open** → **Open**.
- **Linux:** open a terminal in the folder and run `sh go-live.sh`.

Paste the keys when asked (on Windows, right-click inside the window to paste) and press **Enter** to accept the defaults. It creates the database, sets up sign-in and publishes the site. At the end it shows:
- the **site link**, to send to your guests;
- the **panel link**, just for you;
- the **admin code** (`XXXX-XXXX`). **Write it down**: it does not come by e-mail.

The site may take about 2 minutes to open for the first time.

### 4. Open the panel
1. Open the panel link, type your e-mail, choose a password and tap **Entrar** (sign in). The panel notices it's your first time and creates your account.
2. Tap the link that arrives in your e-mail. The panel signs you in by itself.
3. Type the admin code.
4. Follow the first setup: name, brand, template and dates. Done! 🎉

The keys only stay in memory while the installer runs. Afterwards, you can delete them on the same pages where you created them.

### 🔄 Updating to a new version
Download the new zip, unzip it and run `go-live` again: it updates the database (without deleting anything) and the site. The panel shows what changed once.

### 🧰 Without the installer (manual setup)
1. **Supabase:** create a free project at [supabase.com](https://supabase.com). In the **SQL Editor**, click **New query**, paste the whole content of `supabase/instalar.sql` and click **Run** (if a "destructive operations" warning appears, confirm: the file doesn't delete data). The result shows your **admin code**: write it down.
2. In **Authentication → Sign In / Providers**, leave only e-mail and password, with **Confirm email** on.
3. In **Authentication → URL Configuration**, put the site link in **Site URL** (for example `https://your-username.github.io/myawards/`) and the same link ending in `**` in **Redirect URLs**.
4. In **Project Settings → API**, copy the *Project URL* and the *anon/publishable* key into `web/js/config.js`. That key may be public. **Never** put the *secret* key (the one marked *secret* or *service role*) on the site.
5. **Site:** the site is just the `web/` folder. On GitHub, create a repository, upload the files and, under **Settings → Pages**, choose **GitHub Actions** as the source. Without GitHub, drag the `web` folder onto [app.netlify.com/drop](https://app.netlify.com/drop), or use Cloudflare Pages or Vercel.

Lost the admin code? In the SQL Editor: `select value from private.secrets where name = 'admin_code';`

### 🖥️ Extras on your computer (optional)
- **Panel as a desktop app:** `install-app.bat` (Windows), `install-app.command` (Mac) or `sh install-app.sh` (Linux) creates a shortcut that opens the panel in its own window, with your awards' name and icon.
- **Test without publishing:** `open-site.bat` opens the site at `http://localhost:5501`.
- **Movie database for suggestions:** one comes built in; to build your season's, see [dados/LEIA-ME.md](dados/LEIA-ME.md). You can also upload spreadsheets in the panel, under **Configurações → Dados** (Settings → Data).

In the panel, the **Ajuda** (Help) tab explains every screen in detail.

## 🛡️ Security and privacy

- **On GitHub (public):** only the site's code and your Supabase address with the public key, which is designed to be public: without sign-in and the database rules, it can't read anything.
- **On Supabase (private):** voters, e-mails, PINs, votes, backups, party details and presentation files. Only admins can see them.
- **PIN:** stored as a hash; five wrong attempts lock it for 10 minutes.
- **Admin:** every account, even the first, only becomes admin with the code shown in Supabase.
- **Nothing gets deleted** by the site: votes have a status (valid or invalidated) and a history, and there are backups.
- **Party files** get random names: only someone with the exact address can open them.

## 🗂️ What's in the folder

```
web/                  → the site (this is what goes online)
  js/config.js        → Supabase address and public key (the installer fills it in)
supabase/instalar.sql → the whole database in a single file
go-live.*             → the installer (Windows .bat, Mac .command, Linux .sh)
install-app.*         → the panel as a desktop app
open-site.bat         → open the site on your computer
assets/               → icon, backgrounds and frames for making graphics in Canva
dados/                → builder for the suggestions' movie database
scripts/              → local server, installer and builders
```

Plain HTML, CSS and JavaScript: no build step, no dependencies for the site to run.

## 📜 License

Open source under the [MIT license](LICENSE): use it, change it and share it freely. The libraries bundled in `web/vendor/` keep their own licenses, noted at the top of each file.
