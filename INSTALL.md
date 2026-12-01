# Installing 'Signal-led Customer Skilling' in Cowork

**Signal-led Customer Skilling** helps CSMs, account teams, MTTMs, and MTTs turn customer materials - Word, PDF, text,
PowerPoint, and Excel files, emails, usage reports, notes, and (if you ask) Teams meeting recaps -
into an evidence-based, role-based skilling plan. No technical setup is needed - just download the
plugin and add it in Cowork.

It runs five stages in one go and does not stop to ask you questions:

1. **Collect artifacts** - reads your files and optional Teams meeting recaps.
2. **Detect signals and summarize** - extracts the customer outcome, adoption and usage signals, audiences, readiness, non-skilling blockers, and missing information into a *Signals Summary* Word document. Every signal records its source, date, and confidence (Confirmed, Probable, or Unconfirmed).
3. **Select the path** - recommends Activate, Deepen, Protect, or Convert and Extend (alone or combined) from confirmed signals.
4. **Map required skills** - maps every required training skill to Microsoft Learn modules and learning paths from a catalog bundled with the plugin (a snapshot refreshed with each release). The result is a separate *Skills Map* Word document with the catalog links.
5. **Build the skilling plan** - gives you a *Skilling Paths proposal* Word document: an executive summary and a full internal MTT review by audience, with a measurement plan and a 60-to-90-day review.

Anything missing is listed as missing information or an assumption in the documents instead of being asked about. Debug logging is off by default; add "with debug" to your request to get a debug block with each stage's message and a debug log at the end of each document.

The result is always a **proposal** for MTT and account-stakeholder validation - never an approved plan.

## 1. Download

Download the plugin ZIP using the link below. It always points to the newest version - you don't
need to build or unzip anything yourself:

[**Download Signal-led Customer Skilling**](https://github.com/true-while/signal-led-customer-skilling/releases/latest/download/signal-led-customer-skilling.zip)

<!-- latest-version:start -->
Latest published version: **v1.1.32** (released 2026-12-01) - [release notes](https://github.com/true-while/signal-led-customer-skilling/releases/tag/v1.1.32)
<!-- latest-version:end -->

Keep the downloaded `signal-led-customer-skilling.zip` file intact - don't unzip it or edit its contents.
(Every past version also stays available on the [Releases page](https://github.com/true-while/signal-led-customer-skilling/releases) if you ever need an older one.)

## 2. Install in Cowork

1. Open **Cowork > Customize > Add > Upload**.
2. Select **choose a file** and pick the `signal-led-customer-skilling.zip` you downloaded, or drag and drop it into the dialog.
   
![Add plugin](addplugin.png)

1. Follow the on-screen installation and consent steps.
2. Confirm **Signal-led Customer Skilling** appears in your installed plugins list.




## 3. Try it out

Start a new Cowork conversation and paste in the prompt below (attach the customer materials first -
files in Word, PDF, text, PowerPoint, or Excel format, plus anything else you have, such as email
threads, usage reports, and renewal notes):

```text
Use Signal-led Customer Skilling to analyze this customer's materials, extract signals and readiness, and
recommend a skilling path: <attach/select the customer files>.
Include my Teams meeting recaps for <customer> from the last 2 weeks.
```

Signal-led Customer Skilling runs all five stages without stopping to ask questions. Each stage posts a short message
(2-3 sentences). You get three Word documents: the Signals Summary (Stage 2), the Skills Map (Stage 4,
required skills mapped to Microsoft Learn catalog items with links), and the Skilling Paths proposal
(Stage 5). Add "with debug" to the prompt if you also want a debug block and a debug log. If the customer outcome is
missing, or the main blocker is not a skilling gap, it still finishes and states clearly what is
missing instead of forcing a recommendation.

## Updating to a newer version

When a new version is published, repeat the install steps above with the same download link -
Cowork will update the existing plugin in place rather than installing a second copy.

---

## Self-test your changes (no developer skills needed)

Use this to edit the plugin's skill files (the Markdown `.md` files) and try them in Cowork on your own computer
before anything is published. It needs Windows and one script, `scripts/package.ps1`, which just zips the plugin
folder. No Python, no catalog build, and no version changes are needed.

Watch a [video walkthrough of this process](https://alex12345.blob.core.windows.net/plugin/cowork-plugin.mp4) if
you'd rather see it done than read it.

1. **Get the files.** Download the
   [repository as a ZIP](https://github.com/true-while/signal-led-customer-skilling/archive/refs/heads/main.zip)
   and unzip it (or `git clone` it).
2. **Edit the content.** Change the Markdown files under `skills/signal-led-customer-skilling/`
   (`SKILL.md` and the files in `references/`). Keep the `---` header block at the top of `SKILL.md` intact.
3. **Zip it.** In File Explorer open the `scripts` folder, click the address bar, type `powershell` and press Enter, then run:

   ```powershell
   powershell -ExecutionPolicy Bypass -File .\package.ps1
   ```

   This creates `dist\signal-led-customer-skilling.zip` in the unzipped folder. The script changes nothing else.
4. **Remove the installed plugin.** In Cowork open **Customize > Plugins**, select Signal-led Customer Skilling,
   and remove it.
5. **Install your ZIP.** Follow [Install in Cowork](#2-install-in-cowork) above, choosing
   `dist\signal-led-customer-skilling.zip` instead of the downloaded release.
6. **Test.** Start a new Cowork conversation and run the prompt from [Try it out](#3-try-it-out).

Repeat steps 2-6 after each change. To go back to the published version, remove your test plugin and install the
[latest release](#1-download).

A self-test ZIP does not include the bundled Microsoft Learn catalog snapshot. That is fine for testing: the skill
looks up the catalog through the live catalog service first and only uses the bundled snapshot as an offline fallback.

---

## For maintainers

To ship a change to this plugin:

1. Make your changes under `skills/signal-led-customer-skilling/`.
2. Push to `main`. Every push triggers the release workflow
   ([.github/workflows/release.yml](.github/workflows/release.yml)), which automatically
   increments the patch version (e.g. `1.1.3` -> `1.1.4`), updates `version` in `manifest.json` and
   `SKILL.md`, downloads a fresh Microsoft Learn catalog into the skill
   (`scripts/build_learn_catalog.py` writes `skills/signal-led-customer-skilling/ms-learn-catalog.json`, bundled in
   the ZIP but not committed), builds the ZIP, publishes it as a new GitHub Release tagged
   `v<version>`, and updates
   the "Latest published version" line above - the download link always serves the newest release.
   (You can also trigger the workflow manually from the **Actions** tab.)

You don't need to edit the version by hand. To start a new major/minor line, set `version` in
`manifest.json` to e.g. `1.2.0` (with no existing `v1.2.0` tag) and push; later pushes continue from
there. Run `git pull` after a push to get the bot's version-bump commit.

To package locally without the catalog, see [Self-test your changes](#self-test-your-changes-no-developer-skills-needed).

The bundled catalog file is a snapshot of the public Learn catalog API: it is refreshed only when a
release is built, and the build fails rather than shipping an empty or oversized file (Cowork limits
each companion file to 5 MB). At runtime the skill instead resolves catalog eligibility by reading
the ESI catalog directly from the esiadmin Dataverse environment (read-only), optionally enriched by
the `skilling-catalog` skill for discovery only - see
[skills/signal-led-customer-skilling/references/04-delivery-and-policy.md](skills/signal-led-customer-skilling/references/04-delivery-and-policy.md).


Keep the same `id` (GUID) in `manifest.json` across updates so Cowork treats it as an update to the
existing plugin rather than a new installation. The release workflow never overwrites or replaces an
already-published version.
