# Eligibility, Capacity, PDc and Policy Controls

## Status of this reference

The policy values below are the operating plan's **11 November 2026 baseline**, not permanent universal rules or a new independent policy verification. Revalidate applicable governing sections, effective dates and regional interpretation at runtime. If unavailable, retain a source-snapshot label and a policy gate. A newer modification date alone does not resolve conflicting authority.

## Catalog resolution

For each proposed learning objective:

1. Read the catalog from the ordered sources in "Catalog sources and order" below: the esiadmin Dataverse table first, the ESI Catalog report second as the fallback, and the public backup portal third. Use the first source that returns the required fields, and record which source answered. Record exact scope, retrieval time, refresh if known and the evidence for each required field.
2. Require PD = Yes and the availability rule below (active, or retiring after the proposed delivery date), plus exact identifier/title/version, official duration/unit, format, audience, prerequisites, language, modality and supported environment. Validate fields absent from the catalog with their authoritative owner. Missing fields remain pending; known incompatible fields make the mapping ineligible.
3. Preserve official duration separately from conceptual learning blocks. Apply the user-supplied multi-session interpretation below when the catalog explicitly gives that pattern; otherwise do not infer a day count from an hour value without an authorized delivery interpretation.
4. Match the package outcome and actual environment. Government environments require explicit support, not commercial parity assumptions.
5. Recheck on retirement, version, audience, environment, format or date changes. Quarantine affected mappings and propose reapproval.

**Resolver boundary:** `skilling-catalog`, if available, may enrich discovery only. Its MTT Indicator is not proof of PD = Yes. Its card-only presentation contract must not replace this skill's dual-view contract. If it cannot return the explicit PD field and required evidence, retain pending eligibility and continue down the source order below, or use an authorized catalog export/owner validation if every source is denied or fails. Never infer missing eligibility from a public Learn page, professional-development day metric or another report's course join.

### Catalog sources and order

| Order | Source | Use |
| --- | --- | --- |
| 1 (primary) | The esiadmin Dataverse table `msdyn_incidenttype` (Catalog Items), described below | Authoritative catalog evidence, including PD eligibility and the status and retirement fields. Read with a SQL SELECT (`ExecuteSql`) against target `esiadmin`. |
| 2 (fallback) | The Power BI "ESI Catalog" report (S-CATALOG in reference 07) | Used when the esiadmin read is denied or fails, or does not expose a required field (for example the retirement date), and the report returns that field. It may be view-only in a given run. |
| 3 (last resort) | The public backup portal reached through `skilling-catalog` (S-PORTAL in reference 07) | Retirement screen and discovery only. It carries no PD flag, MTT indicator or capacity fields, so PD = Yes stays pending. |

A denied or failed read stops that path only; move to the next source with no alternate identity, permission escalation or protection downgrade. Never mix values between sources for the same field without labelling each. If sources disagree on status or retirement, treat the item as conflicting until the owner resolves it.

### Class availability rule (apply per proposed delivery date)

Apply this rule to every proposed class and to each of its proposed delivery dates, using the date from the plan, not the run date:

1. **Eligible on that date** when the item has status Active, or when it carries a retirement date that is later than that proposed delivery date.
2. **Ineligible** when the item is retired (status Inactive or Retired with no retirement date later than the delivery date), or when its retirement date is on or before the proposed delivery date, even if its status is still Active. Do not propose it; flag it and propose a remap with reapproval.
3. **Pending** when status and retirement date cannot be read. Never assume active.
4. **Retiring soon:** when the retirement date is later than the delivery date but within the plan window (or within 90 days after the last delivery, if the owner has defined no other period), keep the item eligible and add the retirement date to the gates and the internal notes.
5. In the third source, which has no dates, an item is eligible only if the portal does not mark it retired (not on a `-table-r` retired page). That is a retirement screen only: the item stays pending for PD eligibility and the availability gate stays pending until a higher source confirms status and retirement date.

Record for each class: the source used, the status, the retirement date (or "none"), each proposed delivery date and the result (eligible, ineligible, retiring soon or pending).

### ESI catalog source (as of November 2026)

The ESI catalog is directly readable, read-only, in the esiadmin Dataverse environment, table `msdyn_incidenttype` (Catalog Items). Read it with a SQL SELECT (`ExecuteSql`) against target `esiadmin`. The authoring source originally reported denied catalog/model reads on the Power BI "ESI Catalog" report under Read-only permission, so that report is the fallback and may be viewable but not queryable in a given run.

**Filter:** esi_isattindicator = true, and either (statecode = 0 and statuscode equal to the Active status reason) or esi_retirementdate later than the proposed delivery date. Read statecode, statuscode and esi_retirementdate for every returned row and apply the availability rule above per delivery date, because a row that passes the query can still be retiring before a later session. Confirm column names and the Active status value with `DESCRIBE msdyn_incidenttype` on the target if a query is refused.

| Field | Authoritative catalog evidence |
| --- | --- |
| msdyn_name | Catalog ID (exact identifier) |
| esi_title | Official title |
| statuscode | Status; must be Active |
| esi_isattindicator | MTT indicator; filter value, not PD proof on its own |
| esi_pdceligible | PDc eligible flag; treat true as the PD = Yes gate |
| esi_standardduration, msdyn_estimatedduration | Official duration in minutes; record both and flag a mismatch |
| esi_viltminimumcapacity, esi_viltmaximumcapacity | Virtual (VILT) seat limits per class |
| esi_deliverytypessupported | Supported delivery types, for example Private Only, or OE and Private |
| esi_catalogitemtype | Catalog item type, for example MOC Courseware |
| esi_externalurl | External course page (internal reference only) |
| msdyn_description | Official description |
| esi_audienceprofile | Audience profile |

Use these fields as authoritative catalog evidence for the current run. Seat limits apply to virtual delivery; for in-person delivery, record the in-person cap only from evidence and leave it pending otherwise. Convert minutes to a readable length (for example 60 minutes is 1 hr), but never convert minutes or hours into PDc. Read the official description and other returned catalog text for an explicit session pattern; a numeric duration alone does not establish one.

**Multi-session catalog duration:** When catalog wording gives a count and a duration per session in the form `N - H hour sessions`, interpret it as N separate delivery days, each with a session of H hours. For example, `2 - 3.5 hour sessions` means two delivery days of 3.5 hours each, seven instructional hours in total, not a single 2- or 3.5-hour class. This is the user-supplied interpretation recorded in reference 07, not a new catalog field or an approved system calculation. Record the original wording, source, session count, hours per session and total hours. A multi-day course remains one course offering, not N separate course offerings. Do not assume the days are consecutive, invent dates or infer a pattern from a numeric total alone.

Preserve both numeric duration fields as returned. If they disagree with each other, or if their meaning or consistency with the session wording is unclear, record the conflict or ambiguity and request catalog-owner validation; do not silently choose a meaning for a numeric field as per-session or total duration. A genuine range, such as `between 2 and 3.5 hours`, is not this count-and-duration pattern; leave ambiguous wording pending. Apply the availability, qualification and calendar checks to each planned day. In the schedule and slide input, show one row per session/day with 3.5 hours per row for the example; do not multiply learner counts simply because the same cohort attends multiple days. Estimate delivery PDc from the evidenced trainer delivery days, not by converting the seven hours to credits: for one trainer over two days, the baseline is 2 delivery PDc, plus applicable prep or travel under the existing rules.

**Example facts verified November 11, 2026 (examples only, revalidate on each run, never defaults):**

| Catalog items | Official length | Seat limits | Delivery |
| --- | --- | --- | --- |
| MS-4018.S01 to MS-4018.S07 | 1 hour each | 1 to 200 VILT seats | Private only |
| MS-4004.1 to MS-4004.10 | 1 hour each | 5 to 40 seats | As recorded at run time |
| MS-4021.01 to MS-4021.13 (CIE) | 1.5 hours each | 5 to 20 seats | In person |
| MS-4018 | 8 hours | 5 to 40 seats | As recorded at run time |

All of the above were active, MTT indicator and PDc eligible at that check.

**Fallback:** if a source is denied or fails, record the denial or error and move to the next source in the order above. If every source is denied or fails, keep every affected mapping as pending, and fall back to the existing pending mapping behaviour (authorized export or owner validation request). Discover actual permissions on each run. A denial stops that access path; no alternate identity, permission escalation or protection downgrade is attempted.

## Capacity states

| State | Evidence required | What the advisor may do |
| --- | --- | --- |
| Unknown | No suitable returned evidence | State the gap and request the necessary scoped source. |
| Indicative | Dated aggregate signal or broad window with filters and coverage | Explore conditional timing; do not name a resource or available slot without evidence. |
| Matched | Exact content qualification, language, teaching zone, modality, environment, candidate window and current operational checks | Report a candidate match, with remaining gates. It is not a reservation. |
| Held | Fresh existing authorized hold record, owner, exact scope and explicit expiry | Report the external state as of the read. Never create, renew or extend it. |
| Confirmed | Fresh existing booking record plus required approvals for the same version and scope | Report verified external confirmation. Never create or modify the booking. |

An expired hold has `reported_state=held`, `effective_state=expired`, and is not described as reserved. Revalidate the match; do not silently promote or reuse it. Stale confirmation is historical until revalidated. The record retains both source state and effective state.

Use the Qualified Preferred, Qualified Ready and Qualified Validate with Trainer rows from the qualification source below for the exact content/version, ranked in that order, and confirm the meaning of each rating with MTTM. A Qualified Validate with Trainer row is low-priority, conditional evidence: it needs a validation with a trainer before the class counts as matched. A combined measure is not bookability proof. In Progress is not delivery-ready evidence. Check live conflicts, leave, prep, travel and backup separately. Teaching-zone ability is not home country.

### Delivery language

Decide the delivery language before choosing trainers, because language qualification outranks every course qualification rating (Qualified Preferred, Qualified Ready and Qualified Validate with Trainer).

1. **Target language.** Use, in this order: a language the customer explicitly requests for the learners' delivery (even when the customer itself works in English); otherwise the language the customer writes and speaks in the supplied inputs (emails, notes, transcripts) when it is not English; otherwise English. Take it from what the customer said or wrote, never from the customer's country, name or the trainers' home country. Record the evidence and its class: customer-confirmed when stated or requested, or proposed assumption when inferred from the language of the inputs. An inferred language goes on the customer confirmation list.
2. **Preference order.** A customer that works in a non-English language gets that language first and English as the fallback. An English-speaking customer that explicitly asks for another language for its learners gets that language first and English as the fallback. An English-speaking customer with no such request gets English. Several requested languages are separate delivery scenarios, each with its own trainer selection.
3. **Language qualification.** Read it from the same esiadmin qualification source as course qualification. Treat a trainer as language-qualified only when the source shows the target language for that trainer; do not infer it from the trainer's name, location, home country or time zone. Keep language rows separate from the course rows: a language characteristic is never course qualification, and the HILT, VILT and Blended learning modality characteristics are still excluded. The exact way the source names languages is unverified, so confirm it with `DESCRIBE bookableresourcecharacteristic` and ask MTTM how languages are recorded.
4. **Catalog language.** The catalog item must be offered in the target language (the catalog language field, or its owner). If it is not, that item cannot be delivered in that language; treat the item as English only and apply the fallback.
5. **Fallback to English.** For each class, if no trainer is free, course-qualified and language-qualified for the target language, deliver that class in English with an English-qualified trainer, mark it as a language fallback, and add a gate for the customer to confirm English delivery. Keep the target-language option visible as an alternative with the reason (for example no language-qualified trainer free on that date) and the closest dates or trainers if any. Never name a trainer for a language without language evidence, and never switch the language silently.
6. **Planning impact.** Teaching language is part of the matched evidence, so a language change reopens the dependent gates (trainer selection, catalog mapping, content permission, class capacity and dates).

### Trainer availability search and continuity

Search availability across all AMS MTTs, not only the requesting manager's team.

1. **Resolve the bench at run time.** Read the org chart under Erin Jacobsen (erinj@microsoft.com), for example the `org_chart` relation with that root, and keep trainers only. At the November 2026 baseline this was about 35 trainers across the teams of Renato Strianese, Peter O'Keefe, Tracey Carisch and Gauthier Choquet; that count and team list are a baseline description, not a default. Record the retrieval time.
   For a confirmed GCC, GCC High or DoD delivery, also resolve Gauthier Choquet's current team from the org chart and identify its trainers within the AMS bench. Team membership is a preference, not evidence of government-cloud access, clearance, qualification or availability; validate any actual environment-specific requirements separately. If the environment or team membership is unknown, record it as pending, do not infer membership or claim no team candidates exist, and make any wider-bench selection conditional on confirming the preference.
2. **Read free/busy for the proposed delivery days** in the customer teaching time zone, using a read-only calendar free/busy capability discovered at run time. Do not open event details beyond free/busy.
3. **Classify each trainer** as clear all days, tentative holds only, partly free or not free across the proposed days, and record the state of each day as free, tentative or busy. A tentative day is not a busy day: treat free and tentative days as available for scheduling, with free ranked above tentative, and treat only busy days as unavailable. A tentative day is still indicative, not a hold or booking, so it needs the trainer's confirmation (added to the later-wave calendars gate). Flag trainers whose local time makes the teaching window late (for example a trainer in Brazil for a late Pacific window) and record their home time zone and local window.
4. **Check course and language qualification** for each trainer who is clear, partly free or tentative only, using the qualification source below, for every catalog item in the plan, checking each against its base course when it carries a suffix, such as `.S`, `.S02` or `.4` (see "Suffixed catalog codes" in "Trainer qualification source"), and for the target delivery language from "Delivery language". Look up the course and language IDs first, then join them to the trainer qualification table; never filter that table by course name (see "Trainer qualification source"). Record per trainer and item `qualification_status` as `qualified_preferred`, `qualified_ready`, `qualified_validate_with_trainer`, `not_listed`, `read_denied` or `not_checked`, and per trainer `language_status` as `qualified` (target language shown in the source), `not_qualified`, `not_checked` or `not_applicable` (English with no non-English requirement). Only course-qualified trainers can be proposed, and for a non-English target only language-qualified ones. A free but not-listed trainer is never proposed for that item; keep them as reserve for other items only, with the reason stated.
5. **Select trainers honestly from the evidence.** Never assume that the requester, the signed-in user, the person who forwarded the request or any named person is the trainer. The requester is a candidate only if they appear on the bench and pass the same availability and qualification checks as everyone else. Run the selection once for the target language, then, for any class with no candidate, once for the English fallback. Build the candidate list per class (a catalog item on a proposed date) from trainers who are free or tentative on that date in the customer teaching time zone, course-qualified for that item and language-qualified for the language being tried, then choose in this order. Availability is judged per date, not per trainer: a qualified trainer who is busy on some dates stays eligible for the dates they can do.
   **Rating priority.** Rank course qualification as `qualified_preferred` first (highest priority), then `qualified_ready`, then `qualified_validate_with_trainer` (lowest priority). Use a Validate with Trainer rating for a class only when no eligible trainer holds Preferred or Ready for it, so it is a last resort before the class stays unassigned. A wider-bench trainer with Preferred or Ready outranks a government-team trainer who holds only Validate with Trainer for that class.
   1. **One main trainer for the whole customer plan.** One trainer for the whole plan is the preferred outcome. For GCC, GCC High or DoD, prioritize eligible trainers on Gauthier Choquet's team: choose a team trainer who covers the most classes, preferring one who covers all. If none can cover a class, use an eligible trainer from the wider AMS bench for that class. For other environments, prefer a single eligible trainer who covers all classes. Within the applicable team preference, rank by coverage with Preferred or Ready, then by `qualified_preferred` for the most items (Preferred beats Ready), then free on the most days as clear rather than tentative, then already supports this customer, then a teaching window within normal local hours. The target language and exact-course qualification remain prerequisites, not tie-breakers: a target-language Qualified Ready trainer outranks a trainer without that language, regardless of team or Preferred rating. A single trainer who covers every class only through Validate with Trainer ranks below two main trainers who cover every class with Preferred or Ready. Never rank on performance.
   2. **Second main trainer when the first cannot cover every class.** If no single trainer covers all classes, the trainer who covers the most classes (counted per class date) is the first main trainer. Keep that trainer for every class date they can do, even if they are busy on some dates. Assign each remaining class date to one second main trainer, the same person for all of them, who is free or tentative and qualified on those dates, so that together they cover every class in the plan. Keep the proposed dates; the other trainer replaces the first only on the dates the first cannot do, and no date is moved silently. For GCC, GCC High or DoD, choose a team trainer first and use the wider bench for classes the team cannot cover. Use the same rating priority and language ranking as above. Add a third trainer only if no pair can cover every class, keeping the number of trainers as small as possible. Record the classes each main trainer covers. Each assigned main trainer adds one plan preparation day / 1 PDc. Do not mix languages within a class; a class is in one language.
   3. **One or two backups.** Name 1 or 2 backups who are free and qualified (course and language) for as many of the classes as possible, listing per class who the backup is. Backups are different people from the main trainers. Rank them by the same order as above, including the rating priority.
   4. **Gaps and language fallback.** A class with no free, course-qualified and language-qualified trainer falls back to English as "Delivery language" step 5 describes, with an English-qualified trainer chosen by the same order. If there is still no free and qualified trainer, the class stays unassigned: write "no qualified free trainer found", list the nearest option (qualified but busy on that date, or free or tentative but not qualified) as information only, and open a gate. Do not fill the gap with an unqualified or unchecked trainer, and do not shift the date silently.
   5. **Classes on Validate with Trainer.** A class assigned on `qualified_validate_with_trainer` stays pending: mark it "validate with trainer", name the trainer and the class, open a gate with an owner role (MTTM or the delivery trainer) and do not treat the class as matched until the validation is evidenced and accepted. The class remains Indicative in the capacity states above.
   Assign one trainer per delivery day by default. Keep the wider AMS bench as reserve only. Record the reason for every selection, and the evidence (read time, free/busy classification, course and language qualification status).
6. **Keep the gate open for what remains unverified.** Calendar free/busy is indicative only. It is not course qualification, a hold or a booking. Without a successful qualification read, no trainer is proposed as matched: list availability as indicative, mark every trainer `read_denied` or `not_checked`, and list "confirm course qualification and later-wave calendars" as a gate with an owner role. After a successful read, narrow the gate to "confirm later-wave calendars and MTTM acceptance of the qualification list". A free calendar plus a qualified trainer supports Matched only when the other Matched evidence in the table above is also present; free/busy alone never moves a capacity state above Indicative.

### Trainer qualification source (as of December 2026)

Course qualification is readable, read-only, in the esiadmin Dataverse environment, table `bookableresourcecharacteristic` (the Delivery Resource Characteristics, Active Bookable Resource Characteristics view). Read it with a SQL SELECT (`ExecuteSql`) against target `esiadmin`, or through the model-driven app list when SQL is unavailable. Each row links one trainer (bookable resource) to one characteristic with a rating value.

**Suffixed catalog codes (base course).** A catalog code with a suffix after the course number is a variant of the same class, so the trainer must be qualified on the **base course** (the code without the suffix). A variant is usually only a slight change of the original content, so base-course qualification lets the trainer deliver it:
- Scaled deliveries: `MS-4018.S`, `MS-4018.S02`, `MS-4018.S03`, `MS-4018.S05`, `MS-4018.S06` and `MS-4018.S07` all need qualification on `MS-4018`. `MS-4019.S` needs qualification on `MS-4019`, and `MS-4019` and `MS-4019.S` are the same class for qualification.
- Numbered versions: `MS-4004.1` and `MS-4004.4` are covered by the `MS-4004` qualification, and `MS-4021.01` by `MS-4021`. The last number after the "." is a slight change of the original content, not a separate course.
- A combined code such as `MS-4018.S07+S06` needs qualification on the one base course, `MS-4018`, not on each suffix.
- Derive the base course from a trailing suffix after the course number: `.S`, `.S` followed by digits, `.` followed by digits (with or without a leading zero), and `+S` followed by digits in a combined code. Strip only that trailing suffix, and never alter the course number itself (`MS-4004` stays `MS-4004`). If the code does not clearly follow the pattern, keep the item pending and ask MTTM rather than guessing a base course.
- Resolve the base course by its exact code (`MS-4018`, `MS-4004`) in the catalog, then use its ID in the join. If the base course is not in the catalog, or maps to more than one record, the qualification stays pending. Never match the suffixed code as text in the qualification table. If the trainer is instead qualified on the exact suffixed item, that row also counts, but the base-course row is enough on its own.
- Qualification is checked once per base course, so one rating row covers all of its variants and every class in the plan that shares that base course. A trainer qualified on `MS-4004` is qualified for `MS-4004.1` and `MS-4004.4`, and an unqualified trainer is unqualified for all of them.
- The base course applies to qualification only. PD eligibility, status, retirement date, duration and seat limits are still read and checked on the exact catalog item (for example `MS-4004.4`) for each proposed date.

**Look up IDs first, then join.** Resolve the identifiers before touching this table, and join the qualification rows to those IDs:
1. **Course ID.** Qualification is held on the base course, so first derive the **qualification course** from the catalog item (see "Suffixed catalog codes" above), then take that base course's record ID from the catalog read (the `msdyn_incidenttype` row found by its exact `msdyn_name` code), and resolve the matching characteristic or course record ID that the qualification rows reference, through the lookup relationship, not through text.
2. **Language ID.** Look up the target language's record ID in its own reference table or characteristic list, by its exact language value, once. Do this for the target language and for English when a fallback may be needed.
3. **Join.** Select qualification rows where the course (or language) characteristic ID equals the resolved ID, then read the trainer and rating value from those rows.
4. **Never filter the qualification table by course name.** Do not use `LIKE`, `contains`, title text or any name match on `bookableresourcecharacteristic` (or its characteristic name) to find a course or a language. Names can be reworded, abbreviated or carry version text, so a name filter returns wrong or missing trainers. A name may appear only in the one-time lookup that finds the ID, and only as an exact match on the code or language value.
5. **Unresolved or ambiguous IDs.** If a course or language ID cannot be resolved to exactly one record, or the join cannot be confirmed, keep that item pending, mark affected trainers `not_checked`, ask MTTM and never fall back to a name filter. Confirm the exact table, column and lookup names with `DESCRIBE` first.

**Filter:** active rows only; rating value = `Qualified Preferred`, `Qualified Ready` OR `Qualified Validate with Trainer` (the last is low-priority, conditional evidence; confirm its exact label and meaning with MTTM); the characteristic is not `HILT`, `VILT` or `Blended learning`. Those three characteristics describe delivery modality, not course content, so they must not count as course qualification; because the join uses the resolved course ID, modality rows cannot match, and if they must be excluded explicitly, resolve their IDs and exclude by ID. Language qualification is read from the same source as described in "Delivery language", joined by the resolved language ID, and is checked separately from the course rows. Compare the catalog version through the resolved ID or the catalog version field, not through characteristic name text. Confirm the exact column and lookup names with `DESCRIBE bookableresourcecharacteristic` on the target if a query is refused, as the lookups are expected to be the resource, characteristic and rating value.

| Result | Meaning |
| --- | --- |
| Row with Qualified Preferred for the exact catalog item or its base course | `qualified_preferred`. Highest-priority course qualification evidence for that trainer and item, as of the read time. |
| Row with Qualified Ready for the exact catalog item or its base course | `qualified_ready`. Course qualification evidence, ranked below Preferred. |
| Row with Qualified Validate with Trainer for the exact catalog item or its base course | `qualified_validate_with_trainer`. Lowest-priority, conditional evidence: usable only under the rating priority and the "Classes on Validate with Trainer" gate above. |
| No row, or a lower rating value | `not_listed`. Not qualified for planning, and never inferred from a related course. |
| Course or language ID cannot be resolved to exactly one record, or the ID join is ambiguous | Pending. Record the ambiguity and ask MTTM. Do not guess a match and do not fall back to a name filter. |

Qualification evidence is separate from modality. Teaching modality (virtual, in person, blended) is checked from the modality characteristics only as supporting context and never substitutes for the course row. If the read is denied or fails, record the denial, mark every trainer `read_denied`, keep the original qualification gate open and use no alternate identity or permission escalation. Trainer names and qualification rows stay on the internal view only. Record the retrieval time and, because no owner freshness rule is supplied, disclose the age and re-read before any operational decision.

Trainer names, home time zones and free/busy classifications stay on the internal view only. Never rank trainers on performance; the classification describes calendar state only.

Unaccounted days are not qualified slots, PDc, free hours or learner reach. Preserve authorized filters. An availability-only filter yielding zero deployment does not prove zero deployment overall. Do not double-count a team within its region or sum overlapping snapshots. No rows, including missing April rows in the historical example, means unconfirmed coverage, not zero capacity or proof that the dataset ended. Offer alternate windows, eligible open enrollment, an authorized partner or approved asynchronous resources only with their own eligibility and scope checks.

## Waves and class prioritization

Each schedule table holds a header plus 10 rows, so one **wave** carries **at most 10 delivery sessions** and is shown on one pair of slides: a customer slide and an internal slide. When a plan has more than 10 sessions, split it into waves; each additional wave adds another pair of slides. A deck therefore has 2 slides per wave and never a continuation of a wave. Fewer than 10 per wave is fine; never pad to reach 10.

**What counts toward a wave.** Each schedule row counts once. A multi-day offering uses one row per delivery day (the `2 - 3.5 hour sessions` example uses two rows) and all of its days stay in the same wave. Sessions on the same date that share one row ("Topic A + Topic B") count once. Plan preparation, travel, optional, placeholder and total lines are not delivery sessions and never take a row; they appear in the PDc ledger, the internal slide cards and the notes.

**Ordering the classes.** Rank every candidate class in this order; the ranking decides which classes are scheduled first, so wave 1 holds the most important:

1. **Evidence-eligible first.** Classes with PD = Yes, availability on the proposed date and a free or tentative, qualified trainer rank above classes that are pending or unassigned. Pending classes go in the later waves and keep their gates. Never propose an ineligible or retired class.
2. **Customer-stated and outcome-critical.** Classes the customer explicitly requested, then those that serve the agreed outcome and the primary route and learning-path task in the cohort decision.
3. **Foundations before advanced.** Keep a prerequisite or foundational class in an earlier or the same wave as the advanced class that depends on it, unless the prerequisite is evidenced as already met.
4. **Theme coverage.** The customer slide shows three learning themes, so where eligible classes exist give wave 1 at least one session in each theme, and prefer breadth over several variants of one course.
5. **Reach and delivery practicality.** Prefer classes that serve the priority cohorts and larger audiences, then those that keep the number of trainers low and the delivery language consistent.
6. **Earlier date** breaks any remaining tie. Never rank on individual performance, and never select at random.

If the user names specific classes, schedule them first.

**Splitting into waves.** Fill the waves in ranked order so that each wave covers a coherent, chronological block of dates: wave 1 has the earliest dates and no later wave starts before an earlier wave ends, except where a dependency requires otherwise. Prefer to break at a natural boundary (a learning theme, a week or a month) rather than mid-theme, and reuse the plan's own wave identifiers when each already fits within 10 sessions. Keep a multi-day offering's days and a combined same-day row together. Number the waves in date order as "Wave 1 of N", with N final once the split is done. A later wave is a proposal subject to the later-wave calendars gate, and the customer confirms it separately; a wave is not a booking.

**Plan-level items are counted once.** Trainer selection, plan preparation and the PDc total are plan-level. Each trainer's plan prep day / 1 PDc is counted once for the whole plan and shown on the wave 1 internal slide (or the wave of its evidenced prep date), never repeated per wave. Each wave's internal slide shows that wave's Est. PDc (delivery days, travel and any selected moderator) and the running plan total, so the wave PDc values plus plan prep add up to the plan total. Keep budget months separate across waves.

**Not proposed.** Ineligible or retired classes are not scheduled. List them once in the internal result as "Classes not proposed (internal only)" with catalog ID, topic, the reason and what would be needed to add them. They carry no schedule row or PDc and are not promised. The customer view shows only the scheduled waves.

## Follow-on learning recommendation (level-based upsell)

Every plan includes a recommendation to offer the next learning levels as a potential upsell: a customer going through L100 classes is offered L200 classes the following month and L300 classes the month after.

**Level of a class.** Read the **Level** of the class on Microsoft Learn. The Learn page shows it as "Level" under "At a glance" (for example "Advanced"), and the Learn catalog data stores it as the `levels` list on the record (the Learn catalog service class lookup by code, or the public Learn catalog). Accept either name and any capitalization. For a suffixed code, look up the base course as described in "Suffixed catalog codes". Map `beginner` / Beginner = L100, `intermediate` / Intermediate = L200 and `advanced` / Advanced = L300.
- If the class record has no level, use the levels of the modules and learning paths in its study guide. If more than one level is listed, use the highest and label it "mixed".
- If the class is not in the Learn catalog, or no level can be read, mark its level "not verified", do not infer it from the course number, title, duration or wording such as "Fundamentals", and give no upsell for that class.
- The Learn level is used only to sequence the recommendation. It is not PD eligibility, ESI catalog eligibility, trainer qualification or an availability claim.

**Rule.** For each product or topic family in the plan, take the highest level among its scheduled classes:
- L100: recommend L200 classes in the month after the last scheduled delivery month, and L300 classes in the month after that.
- L200: recommend L300 classes in the month after the last scheduled delivery month.
- L300: there is no higher level, so no level upsell for that family.
Derive the month names from the last scheduled delivery month of the plan. If no delivery date is evidenced yet, show the months relative to the last wave ("the month after the last wave") and mark them pending.

**Choosing the recommended classes.** Pick up to 3 classes per level from the Learn catalog that share the scheduled class's product or topic family (and role or audience where known) at the target level, most relevant to the plan's outcome and learning path first. A recommended class still has to pass the ESI catalog checks (PD = Yes, Active or retiring after the proposed month, exact identifier, duration) before it can be proposed; until then label it "potential, pending catalog validation".

**Status.** The recommendation is not a proposal. The recommended classes are not scheduled, take no schedule row, are not counted in a wave, the 10-session limit or any PDc total, and get no trainer. Trainer availability, language and qualification are checked only if the customer accepts, and any acceptance is subject to the customer's interest, budget and the later-wave calendars gate. Never create a hold or booking for them.

**Where it appears.** Show it in the description of the internal slide of the last wave (one short sentence, for example "Next: L200 in Apr, L300 in May (to offer)") and in the speaker notes with the class codes, titles, Learn levels, months and caveats, and in the internal Markdown result. Keep it off the customer slide and the customer-view draft unless the user asks for it, and then use plain wording with no course codes or PDc.

## Day-based estimation

Use these baseline rules only with applicable current policy evidence. Keep `estimated_credits` separate from `approved_system_credits`.

| Baseline rule | Required planning treatment |
| --- | --- |
| One trainer delivery day equals one PDc; whole credits, minimum one per line | Count actual delivery days. No generic hours divided by eight, fractional-hour proration or invented rounding. |
| Days drives credits; Quantity represents delivery/audience links | A multi-day course can retain Quantity = 1. Three audience links do not necessarily mean three trainer days. |
| Three one-hour sessions on one day use one credit; on three days use three | This is a supported illustration, not permission to compress standard courses or pack unlimited sessions. |
| Plan preparation | Estimate one preparation day, 1 PDc, per trainer assigned to the plan, regardless of the number of courses, suffixes, classes or delivery modality. Count each trainer once; do not add separate per-class prep. Unassigned backups do not add prep. Prep and travel are still entered as their own approved lines and NDT records; nonstandard preparation goes through SWR where required. |
| Travel for in-person delivery: add 2 PDc | 1 PDc for the day before the first session day and 1 PDc for the day after the last session day. Non-consecutive in-person days need separate treatment and an explicit travel assumption. |
| Max-capacity setting 81 or above prompts moderator Yes/No | The prompt is not a mandatory moderator or universal class cap. Yes adds one credit per trainer delivery day. Show the moderator as "not included" unless the user selects it. |
| Double Capacity doubles the training-line credits while Days stays unchanged | Authorized operations must update resource count to two after approval and before Scheduling. This skill only identifies the dependency. |
| Combined moderator/second-resource arithmetic is undocumented | Do not combine standalone formulas into a presumed total. Use null for the unresolved combined total and request the official system calculation. |
| AER still requires a catalog item | Do not fabricate a combined code. Follow the authorized one-item-per-line and post-approval delivery-item process if still applicable. |

**Estimating rule:** Est. PDc = trainer delivery days, plus 1 plan-preparation PDc per assigned trainer, plus 2 travel PDc for each in-person delivery, plus 1 moderator PDc per trainer delivery day only when a moderator is selected. The user-supplied plan-prep rule replaces the historical per-line and suffix-specific prep estimates recorded in reference 07; it applies to virtual and in-person plans. For example, one assigned trainer delivering a 3-day in-person immersion estimates 3 delivery + 2 travel + 1 plan prep = 6 PDc; a 3-day virtual offering with one assigned trainer estimates 3 delivery + 1 plan prep = 4 PDc.

**Plan-level prep:** Include this estimate in every skilling plan, including plans without proposed delivery dates. One trainer assigned to multiple classes or different courses still has one estimated plan-preparation day; two assigned trainers have two. A backup adds prep only if assigned to prepare the plan. If the assigned trainer count is unknown, show 1 day / 1 PDc per trainer with the total pending; a clearly labeled hypothetical scenario may state a trainer-count assumption. Do not equate an unknown count with zero.

Record each assigned trainer and the single prep allocation in the internal ledger, linking related class rows without adding prep again. Allocate prep to its evidenced month and budget envelope; if the date or allocation is unknown, mark the affected monthly totals pending rather than assigning it arbitrarily. If a plan spans budget envelopes, seek authorized allocation and policy confirmation; never transfer credits between envelopes. The plan-level estimate does not waive exact-item eligibility, qualification or other delivery checks. In the internal plan description, adjacent to the estimate, state exactly: "this is an estimate and the final prep duration with PDC will be confirmed with MTTM".

Show each forecast line with Days, Est. PDc and a "Built from" column (for example "3 deliver + 1 prep" or "2 deliver + 2 travel"), then a subtotal for each budget month and a grand total. Keep each budget month separate; the grand total is a planning sum, not transferable credit. These remain estimates with no approved system total; keep `estimated_credits` separate from `approved_system_credits`.

Estimate a simple base scenario only when the day pattern is evidenced or explicitly hypothetical. Unknown official duration allows a labeled hypothetical sensitivity case, not a course-backed estimate. Extras other than the prep, travel and selected moderator lines above remain unknown, which means an incomplete base estimate with exclusions, not an exact all-in total. No future automation release is assumed to reduce cost.

Group delivery demand by actual delivery month and authoritative region/CSL/CSD/account mapping; allocate shared prep separately to its evidenced prep month and envelope. Use separate month rows; month totals are not transferable credit. No rollover or cross-region/CSL transfer is assumed. Within-CSL CSD adjustments require authorized evidence. Cross-region teaching is not budget transfer. Unknown budget yields unknown feasibility even if the demand arithmetic is known.

Preserve ledger definitions: the baseline maps Draft to Committed, beyond Draft to Allocated and Completed to Utilized. A locally drafted recommendation is not a system Draft record or a commitment. Do not treat Credits Consumed from Budget as net utilization because it can include all statuses and omit cancellation effects. Reconcile actual completed utilization and returns/losses with the authoritative ledger.

## Scheduling and registration baseline

T means the relevant delivery start in the approved operational calendar. These are independent controls, not interchangeable deadlines.

| Baseline control | Implementation consequence |
| --- | --- |
| Standard PD request five to ten weeks before T | Derive each wave's window from its own current proposed date. A two-week QuickStart does not waive this window. |
| Approval within five business days; Scheduling handoff at least four weeks before T | Allow for the actual business calendar and approver capacity. Never promise approval timing. |
| Publication no earlier than 60 days before T | This skill does not publish. Include the limit in the authorized handoff checklist. |
| Rescheduling honors the five-week SLA; under six business days before original T cancels unless exception approved | Propose a human decision, not an automatic reschedule or cancellation. |
| Minimum five registered learners at T minus six business days for applicable standard PD | Count individually registered eligible learners, not invited or estimated attendees. A deficient cohort triggers the authorized exception/reschedule/cancellation review; do not pad it. |
| Two trainers require registrations at least equal to the first trainer's maximum at that checkpoint | Verify the selected class cap. Double Capacity payment alone does not preserve both resources. |
| OE conversion exception by T minus twelve business days | Custom/non-consecutive, in-person/hybrid and restricted cases do not automatically qualify. OE conversion can lose credits. |
| No bulk enrollment or walk-ins | Draft individual-registration instructions only. Do not register on behalf of others. |
| Learner cancellation no later than two business days before the event; ten recommended | Keep this separate from delivery cancellation and PDc recovery. |

Compute calendar-week offsets with current dates and named time zones. Business-day deadlines require a verified weekend/holiday calendar. If that calendar is unavailable, show the formula and a provisional cutoff, clearly unverified, or leave the date unset. Do not wait for a preceding wave to finish when a later wave's request deadline comes first.

## Cancellation conflict and change control

The source's newer PDc FAQ says eligible customer/low-enrollment cancellation at three or more weeks returns credits; the older program policy uses five weeks. Retain both citations and seek Program or REEL determination before a commitment or recovery promise. Do not silently select the favorable rule or reinterpret request lead time as cancellation recovery.

Other baseline distinctions: Draft deliveries and specified program/trainer/data-entry causes return credits; OE conversion loses them; cancellation of one audience on a shared line does not return the day unless all deliveries on that line cancel, subject to policy. Rescheduled credits move with delivery month, which requires new monthly feasibility review. Extra approved days need a new AER through authorized roles. The advisor never executes these changes.

Any material change to content, audience, language, time zone, modality, environment, month or dates reopens its dependent gates. Record old/new values, reason, evidence, owner and impacted approvals. No approval is silently carried to a new scope.
