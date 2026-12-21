# Source Register and Transformation Notes

## Authoring source

**S-PLAN:** Signal-led Customer Skilling - Detailed Program and Operating Plan.docx, proposed operating design version 0.2. This specification uses the authorized read-only normalized extraction of the saved source at **2026-11-11T16:07:16Z**, containing 18 sections and 30 tables. The incorrect native table of contents was omitted from the extraction. Source content was not changed, and its document package is not a template for the new document.

The source is design authority for this transformation, not proof of present-day catalog eligibility, budget, staffing or policy approval. The identifiers and snapshot date above are provenance, not runtime parameters.

**S-INTAKE:** CSM-Curated-Delivery-Intake-Checklist.docx, owner Gauthier Choquet, supplied in chat on 2026-11-11 from his OneDrive. It is a collaboration aid for curated delivery scoping calls, optional, tuned for Public Sector and Education engagements. Its wording was normalized (no contractions or em dashes) with meaning preserved, and it is used for reference 08. It is design input, not evidence of any customer answer, feature availability or approval.

## Traceability map

| Proposed file | Governing source sections | Transformation |
| --- | --- | --- |
| SKILL.md | 1, 3, 4, 11, 14, 15 | Convert narrative intent into bounded trigger, workflow and read-only guardrails. |
| references/01-contracts-and-evidence.md | 2, 3, 11, 13, 16 | Define typed fields, evidence states, freshness and capability fallbacks. |
| references/02-decisions-and-journeys.md | 4, 5, 8, 11 | Make route/ring choices and relative journey dependencies explicit. |
| references/03-package-library.md | 6, 7 | Preserve eight outcomes, entry/exit gates and exclusions without fabricated catalog mappings. |
| references/04-delivery-and-policy.md | 6, 9, 10, 12, 17, 18 | Convert policy summaries into runtime-validation gates and state rules. |
| references/05-output-contracts.md | 11, 13, 16 | Separate internal and customer views; define reusable output records. |
| references/06-validation-and-handoff.md | 14, 15, 16 | Add observable planned tests and a future installation checklist. |
| references/08-intake-checklist.md | S-INTAKE Parts 1 to 4 | Convert the checklist into a typed intake contract with field states, a minimum-to-start rule, an intake gap list and sector gates. |

The contract names, explicit unknown/effective-status fields, capability adapters and test IDs are proposed authoring designs. They are not current Microsoft APIs or policy terminology. The read-only execution boundary is deliberately tighter than the broader operating plan.

## Upstream references recorded by the operating plan

These internal addresses are traceability pointers, not fresh retrievals performed during this conversion. Reopen them only through permitted access. Do not place them in the customer-view draft.

**S-PDC:** PDc FAQ. The source recorded last-saved metadata of 22 October 2026 and relevant PDc 2.0 updates dated 15 October. Relevant sections include the rate card, planning, Days and Quantity, prep/travel, moderator, second resource, delivery statuses, cancellation, monthly budget and transfer scenarios. Both cancellation conflict and inconsistent launch-day references require owner review.

https://microsoft.sharepoint.com/teams/TrainingProgramManager/Shared%20Documents/General/Field%20Resources/TPM%20FAQs/PDc%20FAQ.docx

**S-POLICY:** FY26 ESI Program Policies.docx. The source reported an FY23 internal title, ambiguous opening date 03/06/2026 and last-saved metadata of 14 May 2026. Relevant sections are private-delivery scheduling/rescheduling/cancellation, low-attended classes, learner cancellation/no-shows, walk-ins, bulk enrollment, unauthorized content, class limits and confidentiality. Preserve the naming/date ambiguity; do not infer a definitive revision from the filename.

https://microsoft.sharepoint.com/teams/EnterpriseSkillsInitiative600/Shared%20Documents/ESI%20GTM/FY24%20GTM%20Resources/MPF%20and%20Policies/Policies/FY25/FY26%20ESI%20Program%20Policies.docx

Owner follow-up references recorded in that source: https://aka.ms/esislas and https://aka.ms/ESIClassCapacities

**S-CATALOG:** ESI catalog, read from three ordered sources (reference 04, "Catalog sources and order"). Authoritative fields: msdyn_name, esi_title, statecode, statuscode, esi_retirementdate, esi_isattindicator, esi_pdceligible (the PD = Yes gate), esi_standardduration and msdyn_estimatedduration (minutes), esi_viltminimumcapacity and esi_viltmaximumcapacity, esi_deliverytypessupported, esi_catalogitemtype, esi_externalurl, msdyn_description and esi_audienceprofile. A class is available on a proposed delivery date when its status is Active or its retirement date is later than that date (reference 04, "Class availability rule"). Example facts were verified on November 11, 2026 (see reference 04); they are examples only and must be revalidated on each run. PD = Yes remains the user-defined authoritative eligibility gate for this design. If every source is denied or fails, mappings stay pending with no permission escalation.

1. **Primary: the esiadmin Dataverse environment**, table `msdyn_incidenttype` (Catalog Items), read-only through a SQL SELECT against target `esiadmin`, filtered to esi_isattindicator = true and either (statecode = 0 and statuscode Active) or esi_retirementdate later than the proposed delivery date.

https://esiadmin.crm.dynamics.com

2. **Fallback: the Power BI "ESI Catalog - Report".** Earlier plan work found its metadata and model reads denied under Read-only access (the user can only read it without Build permission), so a run may only be able to view it. Use it when the esiadmin read is denied or fails, or lacks a required field.

https://msit.powerbi.com/groups/me/reports/70feecbd-3e22-4ad6-8025-b125088db249/bdf9dfc74090d905a945?experience=power-bi

**S-PORTAL:** 3. **Last resort: the tpm-cheat-sheets backup portal**, through the `skilling-catalog` skill. It is public, static and community-maintained, and carries no PD flag, MTT indicator, dates or capacity. Use it only to confirm an item is not marked retired (not on a `-table-r` page); PD eligibility and the availability gate stay pending.

https://true-while.github.io/tpm-cheat-sheets/

**S-CAPACITY:** MTTM-Dashboard, Trainer Team workspace, Booking Year View. Earlier reads were filtered unaccounted-day signals; dataset refresh was not verified. They were not qualified slots, holds, PDc or employee-performance measures.

https://msit.powerbi.com/groups/me/reports/5b42a6b6-e7ef-4686-876d-96df4f991dc8/71140f1e27448172e1bc?experience=power-bi

**S-AVAILABILITY:** AMS MTT trainer bench and calendar free/busy. The bench is resolved at run time from the org chart under Erin Jacobsen (erinj@microsoft.com); at the November 2026 baseline it held about 35 trainers across the teams of Renato Strianese, Peter O'Keefe, Tracey Carisch and Gauthier Choquet. Free/busy reads are indicative availability only, not qualification, holds or bookings. Trainer names and calendar classifications are internal only.

**S-GOVTEAM:** User-supplied preference on 2026-12-18: look primarily for a trainer on Gauthier Choquet's team for GCC, GCC High or DoD delivery. Resolve current team membership from authorized org-chart evidence; the preference does not establish access, clearance or qualification.

**S-QUALIFICATION:** Delivery Resource Characteristics, Active Bookable Resource Characteristics view, esiadmin Dynamics 365 (table `bookableresourcecharacteristic`), supplied by the user on 2026-12-15 with the filter rating value = Qualified Ready and characteristic not HILT, VILT or Blended learning. The course and language IDs be looked up first and joined to this table, and that it is never filtered by course name. Read-only. It is the course qualification evidence for a trainer and catalog item. The column names, the characteristic-to-catalog mapping and the freshness rule are not verified and need a `DESCRIBE` check and owner confirmation. Trainer names and qualification rows are internal only.

https://esiadmin.crm.dynamics.com/main.aspx?appid=722b5c82-0825-40db-b769-3603d146879f&pagetype=entitylist&etn=bookableresourcecharacteristic&viewid=7e7fe0be-277f-4f14-9484-261412680ab4&viewType=1039

**S-QUALTIERS:** User-supplied selection rule on 2026-12-20: prefer one main trainer for the whole plan; when that trainer lacks a required qualification, select a second main trainer so the two cover every required class. Qualified Preferred has the highest selection priority, and Qualified Validate with Trainer is possible with low priority. Reference 04 defines the rating order, the Validate gate and the ordering between Ready and Validate; the exact rating labels and their meaning need MTTM confirmation. This rule does not establish qualification, availability, access or approval.

**S-LEARNLEVEL:** Microsoft Learn catalog, the Level of a class, learning path or module (shown as "Level" on the Learn page, for example Beginner, Intermediate or Advanced; stored as the `levels` list in the catalog data), read through the Learn catalog service class lookup (`GET /classes/{code}`) or the public Learn catalog. Used only to sequence the level-based follow-on recommendation (L100, L200, L300; reference 04). The Learn catalog does not contain every class code, so a missing class has no verified level. It is public learning evidence and does not establish PD eligibility, ESI catalog eligibility or trainer qualification.

**S-PDCRULE:** Historical PDc estimating rule supplied and approved by the skill owner, Gauthier Choquet, on November 11, 2026: 1 PDc per trainer delivery day, plus 1 prep PDc per virtual delivery line, plus 2 travel PDc per in-person delivery, with worked examples of 5 PDc for a 3-day in-person CIE immersion and 4 PDc for a 2-day on-site immersion. Its prep component is superseded by S-PLANPREP; it is not an approved system calculation.

**S-PDCSUFFIX:** Historical user-supplied update on 2026-12-17: classes with different suffixes of the same course require one prep day per trainer, not per class. Superseded by S-PLANPREP; it is not evidence of an approved system calculation or organizational policy approval.

**S-PLANPREP:** User-supplied update on 2026-12-18, clarified to replace the earlier class-prep calculation: estimate one preparation day / 1 PDc per trainer for the skilling plan. The final prep duration and PDc require MTTM confirmation. This is not an approved system calculation or organizational policy approval; reference 04 is the current planning treatment.

**S-SESSIONDURATION:** User-supplied interpretation on 2026-12-18: catalog wording such as `2 - 3.5 hour sessions` means two delivery days of 3.5 hours each. Reference 04 defines the planning treatment and ambiguity gates. This interpretation is not evidence of catalog eligibility or an approved system calculation.

**S-DECK:** User-linked presentation. Content and title were not read because sensitivity-label verification failed. No slide content is reconstructed or attributed in this specification. A future authorized readable copy may be reconciled as a separately logged change.

## Historical data exclusion

The operating plan's November 2026 and January-to-March 2027 capacity snapshots, named-team counts, fixed pilot launch/wave dates, proposed percentage triggers, fixed freshness intervals, hold-expiry suggestion and illustrative teaching-day estimates are not installed as defaults. Its missing April rows support an unknown-coverage test only. No capacity totals are copied into the package library. The November 11, 2026 catalog example facts, the AMS bench size and team list are recorded as dated examples and a search scope, not defaults. Fresh runtime scope, dates, filters, definitions, budgets and operational records must govern every actual recommendation.

## Authoring standard

The core uses the Agent Skills specification at https://agentskills.io/specification: name and description required; only name, description, license, compatibility, metadata and allowed-tools are permitted top-level keys. This draft uses only name, description and a flat string-valued metadata map. The directory matches the lowercase hyphenated name. The description is kept below the hard 1,024 UTF-16-unit limit. No allowed-tools field is supplied because tool availability and permission have not been bound. Omission is not a permission grant.
