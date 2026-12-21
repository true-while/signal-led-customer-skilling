# Installing 'Signal-led Customer Skilling' in Cowork

**Signal-led Customer Skilling** helps CSMs, account teams, MTTMs and MTTs use authorized customer
materials and scoping notes to draft an evidence-led skilling journey and delivery plan.

The skill recommends an Activate, Deepen, Protect or Extend route and a feature/app or persona/role
learning focus. It identifies readiness, catalog eligibility, trainer availability, language, budget
and policy gaps. Checks depend on available tools, permissions and current evidence; missing or
conflicting information stays pending. It may ask for missing details.

For example, catalog wording `2 - 3.5 hour sessions` means two delivery days of 3.5 hours each.
Ambiguous or conflicting duration evidence requires confirmation.

The result is always delivered as a draft slide file built from the slide-generator templates: PowerPoint by
default, or HTML when you explicitly request it. The full Markdown plan, with a separate customer-safe draft when
needed, is the supporting record. When no sessions can be proposed yet, the file still appears with
**Pending confirmation** fields. Each wave holds at most 10 sessions and gets its own pair of slides (customer and
internal); a plan with more than 10 sessions is split into waves, so 25 sessions give 3 waves and 6 slides. The most
important classes go in wave 1, and plan preparation is counted once for the whole plan.
Slide generation can be blocked by unavailable tools or missing access, in which case the response states why.

Planning estimates include one preparation day / 1 PDc per assigned trainer for the whole plan, not
per class. The final prep duration and PDc must be confirmed with the MTTM; estimates are not approved
system totals. The plan also includes an internal follow-on learning recommendation: classes are read at L100 (beginner), L200 (intermediate) or L300 (advanced) from Microsoft Learn, and the next levels are offered as a potential upsell, L200 the month after the last delivery month and L300 the month after that. It appears in the internal slide description and notes, is not scheduled or counted in PDc, and stays off the customer slide. The skill prefers one main trainer for the plan and adds a second main trainer when the
first lacks a required qualification, so together they cover every class; each main trainer adds one prep
day. Qualified Preferred has the highest priority, then Qualified Ready; Qualified Validate with Trainer is
low priority and needs a validation gate. For GCC, GCC High and DoD, the skill prioritizes qualified, available trainers on
Gauthier Choquet's team, with the wider AMS bench as fallback. Team membership does not establish
government-cloud access or clearance.

Results are **draft proposals** for human validation. The skills do not book, register, submit or send.

## 1. Download

Download the plugin ZIP using the link below. It always points to the newest version - you don't
need to build or unzip anything yourself:

[**Download Signal-led Customer Skilling**](https://github.com/true-while/signal-led-customer-skilling/releases/latest/download/signal-led-customer-skilling.zip)

<!-- latest-version:start -->
Latest published version: **v2.0.9** (released 2026-12-21) - [release notes](https://github.com/true-while/signal-led-customer-skilling/releases/tag/v2.0.9)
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

Start a new Cowork conversation. Attach authorized customer materials and scoping notes, and include
the desired outcome, audience, tenant environment, delivery language, dates, time zone and constraints
where known. For example:

```text
Use Signal-led Customer Skilling to draft a skilling plan from the attached notes.
Show the proposed sessions, open questions and an internal delivery plan.
Create a separate customer-safe draft.
```

Review the draft, its open gates and sources. Where the required outcome or audience is missing, the
skill may return an intake gap list rather than a definitive recommendation, and the slide file shows
**Pending confirmation** fields. Expect a draft PowerPoint deck, or an explicit reason it could not be generated.

### Choose PowerPoint or HTML

PowerPoint is the default. To request it explicitly, add:

```text
Generate the skilling plan slides as a PowerPoint file.
```

To generate HTML **instead of PowerPoint**, include this in the request:

```text
Generate the skilling plan slides as an HTML file instead of PowerPoint.
```

The HTML includes a customer-facing page and an internal-only page and notes. Do not send the whole
HTML file to the customer, even if notes are hidden when printed. Review and export only the
customer-facing page, subject to your organization's sharing rules.

For a separate internal MTT class report, request an HTML delivery summary with the relevant delivery
ID. It is not the same as the skilling-plan HTML slides and is not for learners.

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
2. **Edit the content.** Change the relevant Markdown files under `skills/`, such as
   `skills/signal-led-customer-skilling/` or `skills/slide-generator/`. Keep the `---` header block at
   the top of each `SKILL.md` intact.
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

The packaging script does not download the Microsoft Learn catalog snapshot; it includes one only if it
already exists in the skill folder. Private-delivery eligibility still requires separate current ESI
catalog evidence, regardless of whether a public Learn snapshot is present.

---

## For maintainers

To ship a change to this plugin:

1. Make changes to the relevant files under `skills/` and update user documentation as needed.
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
