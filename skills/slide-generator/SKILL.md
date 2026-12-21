---
name: slide-generator
description: |
  Generate the customer skilling training plan PowerPoint deck from template/template.pptx:
  slide 1 is a customer-facing draft plan with a training schedule, slide 2 is an INTERNAL ONLY
  plan with delivery logistics, PDc calculation, trainers and SWR deadline.
  Called by signal-led-customer-skilling on every skilling-plan run, with the slide input block. Also use when asked to "create the skilling plan slides", "build the training plan
  deck", "generate the customer skilling PowerPoint" or "make the SWR submission slide".
  Produces a two-page HTML file from template/template.html only when HTML output is explicitly requested.
  Do NOT use for catalog lookups, trainer capacity reports, MTT delivery reports or Word documents.
  Output is a draft file only; nothing is sent, booked or submitted.
metadata: {
  version: "2.0.7"
}
---

# Slide Generator

## Output format

The default output is the PowerPoint deck built from `template/template.pptx`. Use the HTML template (`template/template.html`) only when the user or the calling skill explicitly asks for HTML output (for example "create it as HTML" or "HTML version"). Never choose HTML on your own, never produce both unless both are requested, and if the request is silent about the format, produce the PowerPoint deck. A run always ends with one of these two files; it is never answered with Markdown only. If the input has no proposed sessions, still build the file from the template with the schedule tables reduced to a single **Pending confirmation** row, and mark every unsupported field **TBD** or **Pending confirmation**. The HTML steps are in the final section, "Optional HTML output". Content and data rules apply to both formats; the PowerPoint file handling and table formatting steps apply only to PowerPoint. The "page 1 / page 2" wording in the limits tables means slide 1 / slide 2 in the deck.

## Input source

Read the **Slide input block** (Template G) of the draft skilling plan that `signal-led-customer-skilling` produced, supplied inline or as a saved Markdown file. Use that block as the single source of truth: map its items to the template's placeholders and table columns by meaning (the block uses descriptive labels, not placeholder names), and take every value, training schedule row and delivery row from it. Do not re-derive values from other sections or from the examples below. If the block is missing, read the same facts from the draft's customer schedule, runbook and rota, monthly PDc ledger, gate tables and customer-view draft, and say so in the speaker notes. If a placeholder has no value in the draft, fill it with **TBD** or **Pending confirmation**, never an example value. After filling the template, recount the sessions, dates, seats and PDc total against the source and fix any difference before returning the file.

When the input includes a plan-preparation estimate and its MTTM confirmation sentence, show the estimate and the sentence together in the internal slide description, never on a customer-facing slide. Preserve the wording exactly: "this is an estimate and the final prep duration with PDC will be confirmed with MTTM". If it does not fit, shorten other internal text instead; keep the sentence on slide 2 (for example in the staffing and policy readiness card) and repeat it in the speaker notes. Never add a slide for it.

## Populate the customer skilling PowerPoint template

The input (training plan details and customer-specific information for the customer context, such as department, delivery preferences, and time zone) must be provided for all placeholders listed below. Missing or incomplete input may result in an inaccurate or incomplete training plan.

Use `template.pptx` as the base presentation from folder `template`. Replace all placeholders using current customer-specific data. Never reuse example values as defaults.

### File handling

1. **Never edit the template in place.** Treat `template/template.pptx` as read-only. Create a working copy named `<Customer>-<MM-DD-YY>.pptx` in the user's working or output folder, not inside the plugin folder. `<Customer>` is the customer name from the input with spaces replaced by underscores and only letters, digits and underscores kept (for example `Contoso_Learning_Academy`). `<MM-DD-YY>` is the generation date from the actual run timestamp in the user's time zone, with two digits each for month, day and two-digit year (for example `Contoso_Learning_Academy-12-16-26.pptx`). Never use the date of a source document, a session date or an example. If the file already exists, add a numeric suffix such as `-2` before the extension instead of overwriting it.
2. **Check the copy before editing.** Confirm that the copy exists and opens, and that it has the same two slides as the template. The finished deck must still have exactly two slides. If the copy fails, report the error text and the path you tried, retry once in a different writable location, and stop if that also fails. Never continue on a file whose state is unknown, and never report a deck as generated when a copy or edit step returned an error.
3. **Edit only the copy, in as few passes as possible.** Collect every replacement first, apply them together, and check the result of each edit step. If an edit step reports an error, reopen the file, find which replacements applied, and redo only the missing ones. Do not repeat an edit that already succeeded.
4. **Verify after editing.** Reopen the saved file and read the text of both slides. Confirm that no `{` or `}` placeholder remains, that no text from the template's original customer remains, and that the session count, dates, seats and PDc total match the input. Render and visually inspect every slide as described below; text extraction alone does not establish that the layout fits. Report the file name and location, any field left as **TBD** or **Pending confirmation**, and the visual verification status.
5. **Do not leave extra files.** Remove temporary files you created. Return only the final deck.

### Table capacity and fit

The template's two schedule tables have a header and 10 session rows. The deck always has exactly two slides, so each table shows at most 10 sessions. Capacity is an upper bound, not a guarantee of fit: wrapped text can make even fewer rows overflow.

1. **Format every populated cell explicitly.** After inserting or replacing text, set every text run in each populated header and data cell to 12 pt; do not rely on inherited table, paragraph or theme formatting. Set each cell's left and right margins to 0.05 in and top and bottom margins to 0.03 in. Preserve the template's font family, header emphasis, colors and alignment. Reset paragraph spacing before and after to zero. Check the saved run sizes and margins after reopening.
2. **Fit to the available table area.** Retain the original table position and width. Set nonzero row heights: start with 0.30 in for the header and each populated session row, adjusting for wrapped text. Keep the table within its original 3.30 in height and clear of other shapes; do not count on PowerPoint to shrink a row below its text and margins. Remove unused rows. Shorten wording without changing meaning, and keep every shown session's date, time, seat count and other required values. Do not add plan preparation, optional, placeholder or total rows; preparation appears in the PDc card, the readiness card and the notes.
3. **Never add slides; keep the most important sessions.** Do not create continuation slides and do not shrink the font. If the input block holds more than 10 sessions, keep the 10 most important and leave the rest off both tables. Use the priority order in the block when it gives one; otherwise keep, in this order: sessions the customer asked for and those that serve the stated outcome, foundational sessions ahead of the advanced ones that depend on them, at least one session per learning theme, then the earlier dates. If a table still overflows after shortening the wording, drop the lowest-priority session rather than adding a slide or reducing the font. Keep the same sessions on both tables, make the session count and PDc total match the sessions shown, and list the sessions left off, with the reason, in the speaker notes and in your final answer so the caller can keep them in the plan.
4. **Render and inspect.** After saving, render both slides to images with an available local presentation renderer, and visually inspect each image at a readable scale. Keep temporary renders local and subject to the source material's sharing restrictions. Check that cell text is readable and not clipped, rows and table boundaries stay within the slide and their reserved area, and tables do not overlap the confirmation box, gate cards or other content. Correct any issue, save, reopen and render again until both slides pass. If rendering or inspection is unavailable or fails, explicitly report that visual fit is **not verified** and the reason; never report a visual pass based only on extracted text or shape coordinates.

### Content length limits (prevent overlap)

Every placeholder sits in a fixed-size box with no auto-fit, so text that is too long spills into the neighbouring box. Keep each value within the limit below. Count characters including spaces and apply the limit to the final text. The limits were derived from each box's size and font in the template (about 0.5 of the font size per character, with a 0.1 inch inset on each side).

**Slide 1 (customer-facing)**

| Field | Max characters | Basis |
|---|---|---|
| `{title}` | 36 | 3 lines, 22 pt bold, 2.7 in wide box |
| `{customer-name}` | 40 | 2 lines, 14 pt bold, shares a box with `{period-scope}` |
| `{period-scope}` | 55 | 2 lines, 12 pt |
| `{session-period}` | 55 | 1 line, 24 pt bold, 9.2 in wide |
| Class pattern sentence under `{session-period}` | 150 | 2 lines, 14 pt |
| `{step1-name}`, `{step2-name}`, `{step3-name}` | 25 | 1 line, 14 pt bold, 2.9 in wide card |
| `{step1-desc}`, `{step2-desc}`, `{step3-desc}` | 60 | 2 lines, 12 pt |
| `{deadline}` (date text only) | 30 | 1 line, 14 pt bold |
| Confirmation list sentence | 240 | 3 lines, 12 pt |
| `{how-runs}` | 3 to 5 statements, each 50 or fewer, 220 in total | about 10 lines, 12 pt, 2.7 in wide |
| Schedule table cells | When 22, Session 24, Length 14, Seats per class 24 | 1 line per cell, 12 pt, 2.2 in columns |

**Slide 2 (internal only)**

| Field | Max characters | Basis |
|---|---|---|
| `{customer-offer-name}` | 55 | 1 line, 24 pt bold |
| `{csm-name}` | 55 | 3 lines, 14 pt bold |
| `{env}` | 45 | 2 lines, 14 pt bold, shares a card with `{start-time}` |
| `{start-time}` | 33 | 1 line, 12 pt |
| `{deadline-internal}` | 65 | 3 lines, 14 pt bold |
| `{work-calculation}` | 60 | 3 lines, 14 pt bold |
| `{features}`, `{format}`, `{readiness}` | 180 each | 5 lines, 12 pt, 3.3 in wide |
| Gate labels (for example "Gate: tenant feature check") | 28 | 1 line, 12 pt bold |
| Delivery table cells | When 14, Catalog item 30 (two IDs may wrap to 2 lines), Topic 15, Length / seats 15, Trainer 15, Est. PDc 10 | 1.5 in columns, 12 pt |

How to apply the limits:
- Shorten by rewording. Use the shortest accurate customer wording, for example "Chat, Notebooks, Outlook" instead of a full session title, and "9 PDc: 6 delivery + 3 prep; 3 MTTs" instead of a full calculation.
- Move the detail that does not fit to the speaker notes (PDc arithmetic, date ranges and risks, source and validation dates) and keep the on-slide text a summary. Never drop a gate, an open approval or a required warning to save space.
- Do not shrink fonts, widen boxes or move shapes to make long text fit. Use the table formatting and session-cap rules above for schedule tables.
- If a value must stay long (for example a customer name), abbreviate it consistently on the slide and give the full name in the speaker notes.
- Before saving, count every field against this table, shorten any that exceed it, and recheck after editing. If the template's box sizes or fonts change, recompute the limits as characters per line = (box width in inches minus 0.2) x 72 / (font size x 0.5), and lines = box height in points / (font size x 1.2).

### Draft Plan 

Slide #1 - provide a concise overview of the proposed training plan, highlighting key objectives, target audience, and expected outcomes. Its a customer viewed slide that contains general training plan information.

Replace the following placeholders:

| Placeholder | Expected value | Example values |
|---|---|---|
| `{title}` | Short, customer-friendly training program title. | Contoso Copilot learning series; Copilot for Fabrikam: plan |
| `{customer-name}` | Customer's official name, department or academy. | Contoso Learning Academy; Fabrikam Finance |
| `{period-scope}` | Training period, delivery platform and technical environment. | Q3 2030, live on Teams, in your commercial environment |
| `{session-period}` | Number of sessions and proposed delivery date range. | Eight live sessions, Aug 6 to Sep 10; Two 90-minute sessions, Aug 12 |
| `{time-zone}` | Customer's delivery time zone. | Central Time (CT); Mountain Time (MT) |
| `{deadline}` | Full date by which customer confirmation is required. | Friday, July 12, 2030; Wednesday, July 10, 2030 |
| `{how-runs}` | Three to five short statements describing delivery format, learning activities, environment limitations and practical application. Include one statement of the delivery language from the input (for example the target language and any English fallback), written in plain customer wording. | Live instructor-led demonstrations; No hands-on labs in this environment; Customer-relevant scenarios; Delivered in the customer's language, English if unavailable |
| `{step1-name}` | Name of the first learning theme: a customer-friendly group of related sessions, not a catalog code. Keep it to 25 characters or fewer. | Create in your apps; Foundations |
| `{step1-desc}` | One short line on what the first theme covers, using only the customer's actual session topics. | Topic A, Topic B and Topic C in the app |
| `{step2-name}` | Name of the second learning theme. | Work across tools; Go deeper |
| `{step2-desc}` | One short line on what the second theme covers. | Topic D and Topic E together |
| `{step3-name}` | Name of the third learning theme. | Put it to work; Apply |
| `{step3-desc}` | One short line on what the third theme covers. | Topic F, then build your own |

Group the proposed sessions into exactly three themes in the order they are taught, so that every session in the schedule belongs to one theme. If the plan has only two themes, name the third as the follow-on step the draft proposes (for example the next decision or a practice step) and mark it **Pending confirmation**. Never leave a `{stepN-name}` or `{stepN-desc}` unresolved, and never reuse theme names or topics from a previous customer.

### Fixed text on slide 1 and slide 2 that must be rewritten

The template still contains sentences that are not placeholders. Rewrite each one from the actual plan, keeping the length and style, so no previous customer's details remain.

| Template text (slide) | Rewrite from |
|---|---|
| "One class per proposed day, {time-zone}. Two offerings of each topic, up to 40 attendees per class." (slide 1, under `{session-period}`) | The real classes per day, offerings per topic and seat limit in the schedule. If the offerings or seats vary, say so plainly or write "seats to be confirmed". Keep `{time-zone}` filled. |
| "Classes to keep, expected seats per class, program contact, champions lead, Copilot licenses in GCC and dates to avoid. Each attendee registers individually." (slide 1, under "Please confirm by") | The actual "Please confirm by" list in the customer-view draft. Name the real environment, not GCC, unless the customer is in GCC. |
| "Gate: GCC feature check" (slide 2 label) | The real environment gate, for example "Gate: tenant feature check". Use GCC only for a GCC customer. |

### Populate Training schedule

Populate one table row per proposed session or offering, sorted chronologically.

For a multi-day offering, use one row per delivery day with that day's session length; retain the distinction between session count and course-offering count, and do not count the same cohort again as unique learners on each day. Copy the per-session durations from the input, not the offering's total instructional hours.

| Column | Expected value | Example values |
|---|---|---|
| When | Day, date and local start time or time range. | Tue Aug 6, 2:00 PM; Mon Aug 12, 9:00–10:30 AM |
| Session | Customer-friendly session title. | Topic A in the app; Topic B overview; Office hours |
| Length | Actual session duration. | 1 hr; 90 min; 2 hrs |
| Seats per class | Proposed or validated attendee capacity. | Up to 30; Up to 80 — pending confirmation; TBD |

Adapt the topic groups, number of offerings, confirmation requests and delivery descriptions to the actual customer requirements. Update the time zone in the table header and add or remove rows as needed.

### Internal Plan

Slide #2 - Provide a detailed view of the internal planning considerations, including delivery logistics, trainer assignments, and SWR submission requirements. This slide is strictly for internal use and should not be shared with the customer.


Replace the following placeholders:

| Placeholder | Expected value | Example values |
|---|---|---|
| `{customer-offer-name}` | Customer abbreviation or name, training offering and internal planning purpose. | Contoso series: SWR submission sheet; Fabrikam plan: design holds, delivery not ready |
| `{csm-name}` | Full name of the responsible CSM or requestor. Include SWR submitter and business segment when known. | Sample CSM; Sample submitter submits; Sample segment |
| `{env}` | Customer tenant environment and delivery method. | Commercial, virtual on Teams; Government cloud, virtual; On-site |
| `{start-time}` | Proposed session start times, including customer time zone. | Starts 10:00 AM or 1:00 PM CT; Starts 9:00 AM and 1:00 PM MT |
| `{deadline-internal}` | Internal SWR submission deadline, including required lead time and any scheduling risks. | Tue, Jul 2, 2030 — 5 weeks before Aug 6; Request window closed Jun 25 — handoff due Jul 3 |
| `{work-calculation}` | Total estimated PDc, monthly breakdown, delivery and preparation credits, number of MTTs and moderator requirements. | 10 PDc (Aug 4, Sep 6); 8 delivery + 2 prep, 2 MTTs. Alternatively: 2 PDc — 1 delivery + 1 prep; moderator excluded |
| `{features}` | Feature availability in the customer's tenant, limitations, validation requirements and fallback options. | Feature X not available in this tenant; confirm tenant by Jul 15, otherwise teach the available alternative. Feature Y requires tenant validation |
| `{format}` | Delivery format, content curation, module combinations, lab availability and customer-specific exclusions. | Demo only, no labs; two 1-hour modules back to back; no customer data sources. Alternatively: 30 min foundations + 60 min app demos; extra topic in office hours |
| `{readiness}` | Staffing readiness, proposed trainers, backup trainers, qualification checks, registration requirements, policy conflicts and outstanding approvals. | 2 MTTs: A. Trainer, B. Trainer. Backup: C. Trainer. Confirm tenant readiness. No partner overlap; 5–40 learners. Alternatively: Seat cap pending; confirm AER and trainer qualification |

### Populate the delivery schedule table

Create one row per proposed delivery session or offering, sorted chronologically. Similar to proposed delivery sessions, include all relevant details for each session to ensure accurate planning and resource allocation.

| Column | Expected value | Example values |
|---|---|---|
| When (ET) | Proposed day, date and start time. Change the header to the actual customer time zone. | Tue 8/6 2PM; Mon 8/12 9AM |
| Catalog item | Validated ESI catalog item ID or combination of IDs for combined modules. | Validated ID from the catalog read; two IDs joined with + for combined modules; TBD |
| Topic | Short internal training topic or course name. | Topic A; Topic B; Topic C + Topic D |
| Length / seats | Combined session duration and proposed or validated attendee capacity. | 1 hr / 30; 2 hrs / 30; 90 min / 80 pending validation |
| Trainer | Proposed or confirmed MTT name. Use a shortened name to fit the table. | A. Trainer; B. Trainer; TBD |
| Est. PDc | Estimated credits attributable to the delivery, including preparation or moderator credits where applicable. | 1; 2 (1 + 1 prep); TBD — policy validation required |


### Data and quality rules

- Expect all relevant data to be sourced from customer communications, meeting transcripts, training catalog, SWR/AER records, trainer availability and applicable delivery policies and provided to the plugin for generating the training plan slides.
- Mark unknown values as **TBD**, **Pending confirmation**, or **Not verified**. Never invent data.
- Distinguish proposed, confirmed, approved and booked arrangements.
- Recalculate session counts, seat capacity and PDc estimates from actual inputs and applicable policies.
- Record sources, validation dates, assumptions and detailed calculations in speaker notes.
- Preserve the template's layout, fonts, colors and visual hierarchy, except for the explicit table-cell sizing and margins above. Keep text concise and within the content length limits, and prevent overflow (see Table capacity and fit).
- Keep slide 1 customer-facing and slide 2 strictly **INTERNAL ONLY**. The deck has exactly two slides.
- Verify that no unresolved placeholders (including `{step1-name}` to `{step3-desc}`) or previous customer data remain before returning the presentation. Search every slide's text for `{`, `}`, "GCC", "Researcher", "Excel", "40 attendees" and other leftovers from the template's original customer, and keep them only when the plan truly says so.

## Optional HTML output

Use this section only when HTML output was explicitly requested (see "Output format"). The data rules, placeholders, fixed-text rewrites and length limits above apply unchanged; slide 1 is page 1 and slide 2 is page 2. `template/template.html` holds the two fixed-size pages (13.333 x 7.5 in, one `<section class="slide">` each) plus a screen-only notes section, and uses `template/background.jpeg`.

1. **Never edit the template in place.** Treat `template/template.html` and `template/background.jpeg` as read-only. Name the working copy `<Customer>-<MM-DD-YY>.html` using the same naming rule as the deck (File handling step 1, with the `.html` extension), in the user's working or output folder.
2. **Make the copy self-contained.** Replace the `url("background.jpeg")` reference in the copy with a base64 `data:image/jpeg;base64,...` URI of `template/background.jpeg`, so the single file displays correctly wherever it is moved or shared.
3. **Check the copy before editing.** Confirm that it has exactly two `<section class="slide">` elements and one `<aside class="notes">`. Apply the same copy-failure and error rules as the deck.
4. **Escape text.** Insert every value as HTML text: escape `&`, `<` and `>`, and never insert markup, scripts or links from input data. Keep the `<style>` block, class names and structure unchanged.
5. **Tables.** Fill the existing `<tr>` rows (10 per table); never add rows, reduce the font or add a continuation `<section class="slide">`. If the input has more than 10 sessions, keep the 10 most important by the PowerPoint session-cap rule above (Table capacity and fit, step 3), and list the sessions left off in the notes section.
6. **Notes section.** Use the screen-only notes (hidden when printed or exported to PDF) in place of speaker notes. Fill `{notes-sources}` (sources and validation dates), `{notes-assumptions}` (assumptions, open items and anything marked **TBD**, **Pending confirmation** or **Not verified**) and `{notes-calculation}` (PDc arithmetic by month and any detail moved off the pages), one `<li>` per fact.
7. **Verify after editing.** Reopen the saved file and confirm that no `{` or `}` placeholder remains (including `{notes-*}`), that no text from the template's original customer remains, and that session count, dates, seats and PDc match the input. Where a browser is available, render the file and check that nothing overlaps or overflows.
8. **Sharing.** Page 2 and the notes section are internal only. Tell the user to share only page 1 (for example by exporting page 1 to PDF), never the whole HTML file.
9. **Do not leave extra files.** Remove temporary files you created and return only the final HTML file.