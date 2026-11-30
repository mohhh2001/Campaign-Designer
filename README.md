# ETPrime Creative Agent

An AI creative partner for **ETPrime campaign creatives**, built on Claude Code. It thinks like a senior visual designer and art director, follows ET's brand rules, researches references on Pinterest, waits for your approval, then builds editable designs and animations directly in your Figma file.

> **Confidential:** this contains ET's internal brand and campaign rules. Share it only with people ET has approved.

---

## What it does

- **Static creatives** — offer, sale, subscription, festive, FOMO, feature-led and partnership campaigns, built as editable layers in Figma.
- **Animated creatives (GIF)** — built on the **Figma Motion** timeline (8–12 minute loop, 8–12 MB target); it asks before downloading the `.gif` and can measure it.
- **Edits, improvements, resizes** to other placements (iOS, web popup, WhatsApp — WhatsApp is always static).
- **Creative QA** — a 14-point check on the Figma canvas before anything is called done.
- **Optional:** a multi-role **ET Creative Studio** (`/et-studio`), **Notion** briefs, and a **feedback memory** that learns your reusable preferences.

Every creative task starts with a **Pinterest shortlist** (up to three references) and waits for your choice in chat — nothing is built in Figma before you approve.

---

## What you need

1. A **Mac** (some checks use built-in macOS tools).
2. The **Claude desktop app**, using the **Code** tab.
3. **Google Chrome** with the **Claude in Chrome** extension installed and signed in to the same Claude account.
4. A **Figma** account with edit access to the file you'll design in, and **Figma Motion** available (it's in beta).
5. Access to this **private GitHub repository** (the owner adds you under *Settings → Collaborators*).
6. The **ET reference pack** from the owner (not stored in GitHub — see below).
7. *Optional:* **Notion** connected in Claude (Settings → Connectors), for briefs.

---

## Set up (once)

1. **Get the project:** open **GitHub Desktop** → *File → Clone repository…* → choose **ETPrime-Creatives** → pick a folder → **Clone**.
2. **Add the reference pack** inside the project folder, keeping these exact names:
   ```
   references/
   ├── ET-Campaign-Framework/   (5 LEVEL PDFs + 5 motion videos .mp4)
   └── ET-Visual-Brand-System/  (4.png, 4.1.png, 6.png, 9.png, 10.png, 11.png)
   .claude/skills/etprime-creative-director/contact-sheets/   (5 PNGs, optional)
   ```
   The agent reads these on every task; if any are missing it will tell you which.
3. **Open the project in Claude:** in the Claude desktop app's **Code** tab, start a session in the project folder.
4. **Chrome:** open Chrome, make sure the Claude extension shows as signed in, and keep it open while the agent works.
5. **Notion (optional):** connect Notion in Claude. Either ask the owner to share the *ETPrime Creative Briefs* database with you, or create your own table with these fields — *Campaign Name* (title), *Brief & Approved Copy* (text), *Format* (Static / GIF), *Status* (Draft, Ready to Design, Ready for Review, Approved), *Preview Link* (URL) — and replace the link in `CLAUDE.md` → "Notion briefs".
6. **Feedback memory:** `feedback-memory.md` holds the team's saved rules. Keep it as the shared standard, or empty it for your own.

---

## How to use it

Just describe the work in chat, with your copy and your Figma link, for example:

> Make a static for the Diwali sale. Headline: … Offer: … CTA: … Size 1080 × 1920. Figma: <link>

The agent will:
1. Check for anything missing (copy, offer, size, Figma link) and ask if needed.
2. Show up to three Pinterest references and ask *"Which reference should I use?"* — reply e.g. **"Go with 1"**.
3. Build it in your Figma file, run the checks, and report back with the frame link.

**Other ways in**
- **Multi-role Studio:** `/et-studio <brief>` (automatic team) or `/et-studio manual: art-director, motion-designer — <brief>`.
- **From Notion:** set a brief to *Ready to Design* and paste its link in chat. When the creative passes QA, the agent adds the Figma link and moves it to *Ready for Review*; approval stays with the reviewer.

**Rules it always follows:** uses your copy word for word (never invents copy), left or centre alignment, ET colours and typography, editable layers (never flattened), Figma work only through Chrome (never the Figma MCP connector), and it never publishes or shares anything.

---

## What's in this repository

| Path | What it is |
|---|---|
| `CLAUDE.md` | Project rules (read automatically) |
| `feedback-memory.md` | Saved reusable rules from designer feedback |
| `.claude/skills/etprime-creative-director/` | Brand and design rules skill, motion reference analysis, GIF check script |
| `.claude/skills/et-studio/` | ET Creative Studio orchestrator (`/et-studio`) |
| `.claude/skills/etprime-campaign-creative-director/` | Original Creative Designer GPT instructions (source only) |
| `.claude/agents/` | The Creative Director agent and 9 Studio roles |

**Not stored here** (see `.gitignore`): the reference pack, contact sheets, Studio job folders, images, videos, GIFs, PDFs, exports and any credentials.

---

## Saving changes

When rules, roles or memory change, commit in GitHub Desktop (summary → **Commit to main**) and click **Push origin**. The agent can make the commit for you; you click **Push origin**.
