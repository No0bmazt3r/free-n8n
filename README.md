<p align="center">
  <img src="https://cdn.simpleicons.org/n8n/EA4B71" alt="n8n logo" width="140">
</p>

<h1 align="center">free-n8n</h1>

<p align="center">
  <b>Your own n8n, with a public URL, in one command.</b><br>
  Fill in one file, run Docker, and sign in as admin. Webhooks from Stripe, GitHub or Telegram reach your computer through ngrok.
</p>

<p align="center">
  <img alt="COST FREE" src="https://img.shields.io/badge/COST-FREE-EA4B71?style=for-the-badge&labelColor=1C1A19">
  <img alt="SETUP ONE COMMAND" src="https://img.shields.io/badge/SETUP-ONE%20COMMAND-F3F0EB?style=for-the-badge&labelColor=1C1A19">
  <img alt="LICENSE MIT" src="https://img.shields.io/badge/LICENSE-MIT-C4A5F5?style=for-the-badge&labelColor=1C1A19">
</p>

<p align="center"><sub>built with</sub></p>

<p align="center">
  <img alt="n8n 3.7.8" src="https://img.shields.io/badge/n8n%203.7.8-EA4B71?style=flat&logo=n8n&logoColor=white">
  <img alt="ngrok" src="https://img.shields.io/badge/ngrok-1F1E37?style=flat&logo=ngrok&logoColor=white">
  <img alt="Docker Compose" src="https://img.shields.io/badge/Docker%20Compose-2496ED?style=flat&logo=docker&logoColor=white">
  <img alt="SQLite" src="https://img.shields.io/badge/SQLite-003B57?style=flat&logo=sqlite&logoColor=white">
</p>

---

## Contents

1. [What you get](#what-you-get)
2. [Getting started](#getting-started)
3. [Your first webhook](#your-first-webhook)
4. [Ready-made workflows](#ready-made-workflows)
5. [Community nodes](#community-nodes)
6. [Configuration](#configuration) · [Everyday commands](#everyday-commands)
7. [Backup, restore and reset](#backup-restore-and-reset) · [Upgrading](#upgrading)
8. [How it works](#how-it-works)
9. [Troubleshooting](#troubleshooting)
10. [Limits and security](#limits-and-security)
11. [License](#license)

---

## What you get

<div align="center">

| | |
|---|---|
| **Admin access straight away** | Your admin account is created from `.env` on first start. No signup screen |
| **A public HTTPS URL** | ngrok gives your account one fixed address, and n8n uses it for webhooks automatically |
| **JavaScript and Python** | Both work in the Code node |
| **Nothing to install but Docker** | No Node.js, no database server |
| **Your data stays** | Workflows, credentials and history survive restarts and upgrades |

</div>

## Getting started

About 10 minutes, most of it downloading.

### 1. Install the prerequisites

<div align="center">

| Tool | Why | Get it |
|---|---|---|
| Docker with Compose | Runs everything | [Docker Desktop](https://www.docker.com/products/docker-desktop/) (Windows, macOS) or [Docker Engine](https://docs.docker.com/engine/install/) (Linux) |
| Git | Downloads this repo | [git-scm.com](https://git-scm.com/downloads) |
| ngrok account (optional) | The public URL. Free, no card needed | [Sign up](https://dashboard.ngrok.com/signup) |

</div>

Open Docker Desktop and wait until it says it's running. To check, this should print a version:

```bash
docker compose version
```

### 2. Download the project

```bash
git clone https://github.com/No0bmazt3r/free-n8n.git
cd free-n8n
cp .env.example .env
```

### 3. Fill in `.env`

Open `.env` in any text editor:

```env
ADMIN_EMAIL=you@example.com
ADMIN_PASSWORD='pick-a-long-password'
NGROK_AUTHTOKEN=paste-your-token-here
GENERIC_TIMEZONE=Asia/Kuala_Lumpur
```

- **Email:** this is only your login name. Nothing is sent to it.
- **Password:** at least 8 characters, and make it strong, because the sign-in page is on the public internet. Keep the single quotes.
- **ngrok token:** copy it from [Your Authtoken](https://dashboard.ngrok.com/get-started/your-authtoken). Leave it empty to use n8n on this computer only.
- **Timezone:** used by scheduled workflows. Pick yours from the [TZ list](https://en.wikipedia.org/wiki/List_of_tz_database_time_zones).

### 4. Start it

```bash
docker compose up -d
```

The first run downloads the images and takes a few minutes. Then find your URLs:

```bash
docker compose logs n8n | grep URL
```

```
Public URL: https://your-name.ngrok-free.app
Local URL: http://localhost:5678 (sign in as you@example.com)
```

On Windows PowerShell, use `docker compose logs n8n | Select-String URL`. If nothing shows yet, wait a few seconds and try again.

### 5. Sign in

Open http://localhost:5678 and sign in with the email and password from `.env`. You're the instance owner, with full admin access.

The public URL works too. ngrok's free plan shows a warning page the first time you open it in a browser: click **Visit Site**. Webhooks never see that page.

## Your first webhook

1. In n8n, create a workflow and add a **Webhook** node.
2. Set **HTTP Method** to `POST`.
3. **Publish** the workflow.
4. Copy the **Production URL** from the Webhook node. It already starts with your ngrok address.
5. Call it from anywhere:

```bash
curl -X POST https://your-name.ngrok-free.app/webhook/your-path -H "Content-Type: application/json" -d '{"hello":"world"}'
```

The run appears under **Executions**. To see the raw requests, open the ngrok inspector at http://localhost:4040.

> **Connecting Google, Slack or other OAuth accounts?** Sign in to n8n through the **public URL** first. Those services send you back to that address, and you need to be signed in there.

## Ready-made workflows

You don't have to start from a blank canvas. Thousands of people share their workflows, and you can import one and change it.

<div align="center">

| Where | What it is |
|---|---|
| [n8nworkflows.xyz](https://n8nworkflows.xyz/) | Independent catalog of 12,000+ workflows. Filter by category, node or difficulty |
| [Its GitHub archive](https://github.com/nusquama/n8nworkflows.xyz) | The same project's workflows as files. Each folder has the JSON, a description and a screenshot |
| [n8n.io/workflows](https://n8n.io/workflows/) | n8n's official template library, where the catalog's workflows come from |

</div>

Good places to start on n8nworkflows.xyz: [Beginner](https://n8nworkflows.xyz/complexity/beginner) · [Personal Productivity](https://n8nworkflows.xyz/categories/Personal%20Productivity) · [AI Chatbot](https://n8nworkflows.xyz/categories/AI%20Chatbot) · [Social Media](https://n8nworkflows.xyz/categories/Social%20Media) · [all categories](https://n8nworkflows.xyz/categories)

### Import one

1. Get the workflow's JSON: download the file, or copy its contents.
2. In n8n, create a new workflow.
3. Open the **⋯** menu at the top and choose **Import JSON**. If you copied it instead, click the canvas and paste with Ctrl+V (Cmd+V on Mac).
4. Open each node with a warning and add your own credentials. Shared workflows don't include any.
5. Replace the author's details, such as sheet IDs, email addresses and channel names.
6. Run it once by hand and check the result, then **Publish** it.

n8n 3 removed **Import from URL**, so older guides that mention it won't match what you see.

If a node shows up as unknown, it's probably a [community node](#community-nodes) you need to install.

> **Look before you run.** These workflows come from strangers. Check the Code and HTTP Request nodes to see what they do and where they send your data. Each workflow keeps its author's license, so check that before reusing one commercially.

## Community nodes

A workflow is what you build. A node is one step in it, such as "send an email". n8n comes with hundreds of nodes, and the community publishes thousands more on npm.

### Install one

Open **Settings → Community nodes → Install** and enter the npm package name. Installed nodes are saved with your data.

n8n only allows nodes it has verified. To install any package from npm, add this to `.env` and run `docker compose up -d`:

```env
ALLOW_UNVERIFIED_NODES=true
```

Only do that for packages you trust: they run inside n8n and can reach your credentials. Read [n8n's notes on the risks](https://docs.n8n.io/integrations/community-nodes/risks) first.

### Find one

**[awesome-n8n](https://github.com/restyler/awesome-n8n)** ranks the 100 most downloaded community nodes, grouped by what they do. A ✅ there means n8n has verified the node, so it works without the setting above. Downloads include automated installs, so a high rank means popular, not safe.

Some to start with:

<div align="center">

| Node | What it's for | Verified |
|---|---|---|
| [`@apify/n8n-nodes-apify`](https://www.npmjs.com/package/@apify/n8n-nodes-apify) | Run Apify's ready-made web scrapers | ✅ |
| [`@mendable/n8n-nodes-firecrawl`](https://www.npmjs.com/package/@mendable/n8n-nodes-firecrawl) | Turn websites into clean data (official Firecrawl) | ✅ |
| [`@tavily/n8n-nodes-tavily`](https://www.npmjs.com/package/@tavily/n8n-nodes-tavily) | Web search for AI agents | ✅ |
| [`@elevenlabs/n8n-nodes-elevenlabs`](https://www.npmjs.com/package/@elevenlabs/n8n-nodes-elevenlabs) | Text to speech and voice AI | ✅ |
| [`n8n-nodes-qdrant`](https://www.npmjs.com/package/n8n-nodes-qdrant) | Vector database, for AI that answers from your documents | ✅ |
| [`n8n-nodes-resend`](https://www.npmjs.com/package/n8n-nodes-resend) | Send email through Resend | ✅ |
| [`n8n-nodes-pdfco`](https://www.npmjs.com/package/n8n-nodes-pdfco) | Read, create and edit PDFs, with OCR | ✅ |
| [`n8n-nodes-evolution-api`](https://www.npmjs.com/package/n8n-nodes-evolution-api) | WhatsApp messaging through Evolution API | No |
| [`n8n-nodes-mcp`](https://www.npmjs.com/package/n8n-nodes-mcp) | Connect workflows to MCP servers | No |

</div>

"No" means you need `ALLOW_UNVERIFIED_NODES=true`. The nodes are free to install, but most connect to a service that needs its own account and may charge.

## Configuration

Everything is in `.env`. Run `docker compose up -d` after changing it.

<div align="center">

| Variable | Required | What it does |
|---|---|---|
| `ADMIN_EMAIL` | Yes | Admin login. n8n won't start without it |
| `ADMIN_PASSWORD` | Yes | Admin password, 8 or more characters |
| `NGROK_AUTHTOKEN` | No | Turns on the public URL. Empty means this computer only |
| `GENERIC_TIMEZONE` | No | Timezone for schedules. Defaults to `UTC` |
| `ALLOW_UNVERIFIED_NODES` | No | `true` allows any community node from npm. See [Community nodes](#community-nodes) |

</div>

The admin email and password are applied on every start, so change them in `.env`, not in n8n. n8n locks those fields in its own settings.

## Everyday commands

<div align="center">

| Command | What it does |
|---|---|
| `docker compose up -d` | Start, or apply changes to `.env` |
| `docker compose stop` | Stop. Your data is kept |
| `docker compose logs -f n8n` | Watch n8n's log. Ctrl+C to leave |
| `docker compose logs ngrok` | See why the public URL isn't working |
| `docker compose ps` | See what's running |

</div>

Everything starts again with Docker after a reboot, unless you stopped it.

## Backup, restore and reset

Your data is in a Docker volume called `free-n8n_n8n_data`, not in this folder. It holds the database and the key that decrypts your saved credentials, so back up the whole volume.

**Back up** to `n8n-backup.tgz` in this folder:

```bash
docker compose stop
docker run --rm -v free-n8n_n8n_data:/data -v "${PWD}:/backup" alpine tar czf /backup/n8n-backup.tgz -C /data .
docker compose up -d
```

Keep that file private: anyone who has it can read your credentials.

**Restore** it, here or on a new computer. This replaces whatever n8n data is there now:

```bash
docker compose down -v
docker compose create
docker run --rm -v free-n8n_n8n_data:/data -v "${PWD}:/backup" alpine tar xzf /backup/n8n-backup.tgz -C /data
docker compose up -d
```

**Reset** to a brand new n8n. This permanently deletes every workflow and credential:

```bash
docker compose down -v
docker compose up -d
```

## Upgrading

Versions are pinned, so n8n only changes when you decide.

1. Make a [backup](#backup-restore-and-reset).
2. Pick a version from the [n8n releases](https://github.com/n8n-io/n8n/releases).
3. In `docker-compose.yml`, set **both** `n8nio/n8n` and `n8nio/runners` to it. They must match.
4. Run `docker compose up -d`.

To go back, restore the backup with the old version numbers. An older n8n can't always read a newer database.

## How it works

```mermaid
flowchart LR
  S[Stripe, GitHub, Telegram...] -->|HTTPS| N[ngrok cloud]
  subgraph PC[Your computer, in Docker]
    T[ngrok<br/>inspector :4040]
    A[n8n<br/>:5678]
    R[runners<br/>JavaScript and Python]
    V[(n8n_data volume<br/>SQLite)]
  end
  N <-->|tunnel| T
  T --> A
  B[Your browser] -->|localhost:5678| A
  A <--> R
  A --> V
```

On each start, `scripts/entrypoint.sh`:

1. Hashes `ADMIN_PASSWORD` and gives n8n the admin account.
2. Asks the ngrok container for the public URL and sets it as n8n's webhook address. Without a token it skips this. If ngrok fails, it gives up after about 45 seconds and starts n8n locally.
3. Starts n8n.

```
docker-compose.yml          the three containers and their pinned versions
.env.example                template for your settings
scripts/entrypoint.sh       admin account, public URL, then n8n
scripts/hash-password.js    hashes the admin password with n8n's own bcrypt
```

## Troubleshooting

<details>
<summary><b>"required variable ADMIN_EMAIL is missing a value"</b></summary>

`.env` is missing or not filled in. Run `cp .env.example .env`, then set `ADMIN_EMAIL` and `ADMIN_PASSWORD`.

</details>

<details>
<summary><b>I can't sign in</b></summary>

- Use the values in `.env`, and run `docker compose up -d` after changing them.
- Check the password is inside single quotes. Without them, `$` and `#` get cut out.
- If `docker compose logs n8n` says "ADMIN_PASSWORD must be at least 8 characters", pick a longer one.
- Safari may refuse to stay signed in on `http://localhost`. Use the public URL, Chrome or Firefox.

</details>

<details>
<summary><b>No public URL, or "ngrok gave no public URL"</b></summary>

Run `docker compose logs ngrok` and look for the error code:

- `ERR_NGROK_105`: the token is wrong. Copy it again from [Your Authtoken](https://dashboard.ngrok.com/get-started/your-authtoken).
- `ERR_NGROK_108`: ngrok is already running in too many places on your account. Stop the others.

Then run `docker compose up -d --force-recreate`.

</details>

<details>
<summary><b>A webhook returns 404</b></summary>

The workflow isn't published, or you're calling the **Test URL**, which only works while the editor is listening. Publish it and use the **Production URL**.

</details>

<details>
<summary><b>"port is already allocated"</b></summary>

Something else is using port 5678 or 4040. Stop it, or change the middle number in `docker-compose.yml`, for example `"127.0.0.1:5680:5678"`, and open http://localhost:5680.

</details>

## Limits and security

- **Your computer has to stay on.** When it's off or asleep, webhooks and schedules don't run.
- **ngrok's free plan** allows 20,000 requests and 1 GB of outgoing data a month. After that the public URL returns 403 until the next month. See [ngrok's limits](https://ngrok.com/docs/pricing-limits/free-plan-limits).
- **This is n8n's free Community edition.** Paid features such as SSO aren't included.
- **Only ngrok is public.** Ports 5678 and 4040 are open to your own computer, not your network. Anyone with the public URL can reach the sign-in page, so use a strong password.
- **Never commit `.env` or a backup.** Git already ignores both.

## License

[MIT](LICENSE) © 2026 Sharvin A/L Kanesan

This covers the files in this repo. Linked workflows and community nodes belong to their authors. n8n has its own [Sustainable Use License](https://docs.n8n.io/sustainable-use-license/), and ngrok has its own terms.
