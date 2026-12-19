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
git clone <this-repo-url> babu-free-ai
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
