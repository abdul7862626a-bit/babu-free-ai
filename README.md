# Babu Free AI — your own free AI tokens setup

Made for babu, 2026-12-18. Simple English, no hype.

## First, the honest truth

**A repo cannot create unlimited tokens.** Nobody can. Anyone who promises
"unlimited free GPT / Claude / Astra" is lying or selling something.

What this repo really does: it sets up **FreeLLMAPI** on **your own computer**.
FreeLLMAPI is an open-source program (github.com/tashfeenahmed/freellmapi, MIT
license). Many AI companies give a small free amount every day or month —
Google Gemini, Groq, OpenRouter, and about 80 more. This program collects all
of **your own** free amounts behind **one address** on your computer. When one
free amount finishes, it switches to the next company by itself.

Rules of this repo:

- Only **your own** free keys, from **your own** accounts.
- No shared keys, no stolen keys, no account rotation, no limit tricks.
- It runs on **localhost only** (`127.0.0.1`) — nobody on the internet can reach it.
- You stay inside each company's free limits. That is the deal.

What you get in real life: a few good free keys = a lot of free coding help
every day. The best models have small daily limits, and free tiers can change
or stop any time. It does **not** include GPT-6.2 Astra (paid only), and when
Claude Code connects to it, the answers come from free models, not real Claude.

## What you need first

1. **Node.js 20 or newer** (version 20.18 to 24). Free from https://nodejs.org
   — download the LTS version and install it like a normal app.
2. **Git** — free from https://git-scm.com (on Mac it may already be there).
3. Your own free API keys (Step 3 below — free, no card).

## Step 1 — Get this repo

Open a terminal (Windows: PowerShell; Mac: Terminal) and run:

```bash
git clone https://github.com/abdul7862626a-bit/babu-free-ai.git
cd babu-free-ai
```

(If Muse gave you this folder as a zip instead, just unzip it and open a
terminal inside the folder.)

## Step 2 — Run the setup (one time)

**Windows (PowerShell):**

```powershell
.\setup.ps1
```

**Mac / Linux:**

```bash
./setup.sh
```

The setup script checks your Node version, downloads FreeLLMAPI into a
`freellmapi` folder, installs it, creates a private `.env` file with a secret
key (it never shows the key), and builds the program. It is safe to run again —
it will not break what is already done.

Then start the program:

**Windows:** `.\start.ps1` — **Mac / Linux:** `./start.sh`

Keep that terminal window open while you use it. To stop, press `Ctrl+C`.

## Step 3 — Open the dashboard and add your free keys

1. Open your browser: **http://127.0.0.1:3001**
2. First time only: create your dashboard account (pick a password you will
   remember). Because you are on the same computer, no extra code is needed.
3. Get your free keys — start with these three, each takes 2 minutes, no card:
   - **Google AI Studio** — https://aistudio.google.com/apikey → sign in with
     your Google account → "Create API key" → copy it.
   - **Groq** — https://console.groq.com → sign up → API Keys → create → copy it.
   - **OpenRouter** — https://openrouter.ai → sign up → Keys → create → copy it.
     (Its free models are limited per day; that is normal.)
4. In the dashboard: **Keys page → add key → pick the company → paste → save.**
   Repeat for each key.
5. On the Keys page, copy your **unified API key**. This one key is what your
   tools will use.

**Never share your keys with anyone. Never paste them in chat. Only into the
dashboard on your own computer.**

### All the free keys you can get (checked 2026-12-18)

More keys = more free AI every day. Free amounts and rules change often, so
if a number here looks different on the company's site, believe their site.
**Start with the first three** — they are the easiest and strongest.

| Provider | Free offer | Get free key | Card needed? | Note |
|---|---|---|---|---|
| ⭐ Google AI Studio (Gemini) | Free every day, limits per model (Flash-Lite about 500 requests/day) | https://aistudio.google.com/apikey | No | **Start with this.** Google may use free-tier prompts to improve its models — no secrets. |
| ⭐ Groq | Free plan, about 100–1,000 requests/day per model, very fast | https://console.groq.com/keys | No | **Start with this.** Sign up with email, Google, or GitHub. |
| ⭐ OpenRouter | Free models (name ends in `:free`), 50 requests/day | https://openrouter.ai/keys | No | **Start with this.** One key, many companies' models. |
| GitHub Models | Free, 50–150 requests/day per model | https://github.com/settings/tokens | No | You already have GitHub. Make a fine-grained token with Models = read-only. Small requests only (8K tokens in). |
| Cloudflare Workers AI | 10,000 "Neurons" free every day | https://dash.cloudflare.com | No | Sign up free, then AI → Workers AI. When the day's amount finishes, it stops — no surprise bill. |
| NVIDIA NIM | Free to test, about 40 requests/minute | https://build.nvidia.com | No | Testing/evaluation only, not for a business product. May ask phone verification. |
| Z.ai (GLM) | GLM Flash models are $0 | https://z.ai/manage-apikey/apikey-list | No | Free Flash models only; bigger GLM models cost money on the same key, so pick Flash models. |
| SambaNova | 20 requests/day per model, 200K tokens/day | https://cloud.sambanova.ai | No | Small daily amount, but big models. Do not add a payment method or free tier ends. |
| Cohere | Trial key, 1,000 calls/month | https://dashboard.cohere.com/api-keys | No | Trial = learning only. **Not allowed for business/commercial use.** |
| SiliconFlow | $1 free credit + some small free models | https://cloud.siliconflow.com/account/ak | No | Global site gives $1 credit. Free-model list changes; check their pricing page. |
| Fireworks AI | $1 one-time trial credit | https://fireworks.ai | No | Small trial only — when the $1 finishes, it stops until you pay. |
| OVHcloud AI Endpoints | No key needed, 2 requests/minute per model | No signup — already built into FreeLLMAPI | No | Slow but truly free, no account. |
| AI Horde | No key needed (or free account for better priority) | https://aihorde.net | No | Volunteers' computers answer you — slow queue, and **never send private things**. |
| Pollinations | No key needed, 1 request every 45 seconds, 100/day | https://enter.pollinations.ai/keys | No | Very slow free lane; good as a backup only. |

**Free, but a card is needed first** (only if you want — never required):

| Provider | Free offer | Get free key | Card needed? | Note |
|---|---|---|---|---|
| Cerebras | $5 trial credit, 30 days | https://cloud.cerebras.ai | Yes | Very fast, but trial ends after 30 days. Adding a card costs nothing by itself. |
| Vercel AI Gateway | $5 credit every month | https://vercel.com/dashboard/ai-gateway/api-keys | Yes | $5/month free stops forever if you ever buy credits. |

**Not free anymore** (old videos may still say free — they are out of date):
Mistral, Hugging Face, Together AI, DeepSeek, Moonshot (Kimi), DeepInfra,
and Novita now want payment before API use. Skip them.

## Step 4 — Connect Claude Code

Claude Code talks to the root address (no `/v1` at the end).

**Windows (PowerShell):**

```powershell
$env:ANTHROPIC_BASE_URL = "http://localhost:3001"
$env:ANTHROPIC_AUTH_TOKEN = "<your unified key from the dashboard>"
$env:CLAUDE_CODE_AUTO_MODE_SERVER = "0"
claude
```

**Mac / Linux:**

```bash
export ANTHROPIC_BASE_URL="http://localhost:3001"
export ANTHROPIC_AUTH_TOKEN="<your unified key from the dashboard>"
export CLAUDE_CODE_AUTO_MODE_SERVER="0"
claude
```

Other tools (Cline, Aider, OpenCode, Codex, Continue) use the OpenAI-style
address `http://localhost:3001/v1` with the same unified key and model `auto`.

Remember: the app is Claude Code, but the brain answering is a free model.
Good for practice and side projects.

## Install direct into Claude — 16 ready skills

This repo also gives Claude Code 16 skills, made for babu's work:

- **video-editing** — cut clips, make vertical Shorts/Reels, hook text,
  subtitles, join clips, fix audio (ffmpeg recipes inside).
- **graphic-design** — thumbnails, banners, logos, posters at exact sizes.
- **data-analysis** — clean data, find trends and top performers, clear charts.
- **marketing** — hooks, titles, captions, hashtags, posting plan, growth checks.
- **youtube-growth** — titles, thumbnail CTR, retention, schedule, Studio
  analytics, monetization path.
- **facebook-growth** — Reels, captions that get comments, posting rhythm,
  avoiding copyright blocks.
- **script-writing** — Urdu/Hindi storytelling scripts: hooks, emotion,
  60-second structure, voiceover matching the picture.
- **website-builder** — modern interactive websites, mobile-first, free
  deploy on GitHub Pages.
- **game-builder** — playable browser games (Canvas/Three.js), phone
  controls, start to finish in one file.
- **seo** — keywords, ranking titles/descriptions for Google and YouTube.
- **copywriting** — ads, product descriptions, sales messages that sell.
- **social-media-manager** — weekly content calendar, captions per platform,
  one video posted everywhere, weekly review.
- **freelancing** — Fiverr/Upwork gigs, pricing, client messages, safe delivery.
- **business-ideas** — small online businesses, validation, first customers,
  simple money math.
- **photo-editing** — resize/crop for every platform, background remove,
  enhance, compress (free tools + commands).
- **english-learning** — daily practice plan, work vocabulary, gentle
  corrections, speaking confidence.

Install them with one command (safe to run again, no downloads):

**Windows (PowerShell):** `.\install-claude.ps1`
**Mac / Linux:** `./install-claude.sh`

The script copies each skill into Claude Code's skills folder
(`~/.claude/skills/<name>/SKILL.md`) and prints the 3 connection lines from
Step 4. Then **restart Claude Code** — the skills appear automatically and
Claude uses them when your request matches (for example: "make a thumbnail"
uses graphic-design; "cut this video into a Short" uses video-editing).

The skills run on your free tokens from Step 3 — your own free keys, inside
each company's free limits. A lot of free help every day, honestly not
unlimited.

## Every day after that

1. Open a terminal in this folder.
2. Windows: `.\start.ps1` — Mac / Linux: `./start.sh`
3. Use Claude Code as in Step 4. Your keys and settings stay saved.

## Safety rules — please read

- **Localhost only.** The scripts lock it to `127.0.0.1`. Never change it to
  `0.0.0.0` and never put it on a public link — anyone who can reach it can
  spend your free quota.
- Your keys are stored encrypted on your computer. The `.env` file holds the
  secret that protects them — never share it, never upload it to GitHub
  (the `.gitignore` in this repo already blocks it).
- If a key ever leaks, delete it on that company's website and make a new one.
- **Free tiers may train on your inputs.** Some companies use free-tier prompts
  to improve their models. So never send passwords, bank details, or private
  documents through free models.
- Each company's rules still apply to you. If a company says "personal use
  only", respect it.

## Problems?

- **"Node version too old"** — install Node.js 20 LTS or newer from
  https://nodejs.org, close the terminal, open a new one, run setup again.
- **Dashboard does not open** — is the start script still running in its
  terminal window? Start it again, then open http://127.0.0.1:3001
- **Models fail or are slow** — your free amounts for today may be finished, or
  a provider is busy. Add another free key (Step 3) or wait for the daily reset.
- Still stuck? Ask Muse. ❤️
