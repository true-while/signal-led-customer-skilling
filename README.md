# Signal-led Customer Skilling

A Microsoft Copilot Cowork plugin for drafting evidence-led customer skilling plans. It helps CSMs, account teams, MTTMs and MTTs turn authorized customer materials and scoping notes into a proposed journey, delivery plan and value review.

## What it does

- Recommends an Activate, Deepen, Protect or Extend route and a feature/app or persona/role learning focus.
- Identifies readiness, catalog eligibility, trainer availability, language, budget and policy gaps. Available sources and permissions determine what can be verified; missing evidence remains pending.
- Always delivers a draft slide file built from the slide-generator templates: PowerPoint by default, or HTML when you explicitly ask for it. The full Markdown plan, with a separate customer-safe draft when requested, is the supporting record. A plan holds at most 10 sessions per wave; a larger plan is split into waves, and each wave gets its own pair of slides (customer and internal), so 25 sessions give 3 waves and 6 slides. The most important classes go in wave 1.
- Interprets catalog wording such as `2 - 3.5 hour sessions` as two delivery days of 3.5 hours each; ambiguous or conflicting duration evidence remains pending.
- Recommends follow-on learning as a potential upsell, using class levels from Microsoft Learn (beginner L100, intermediate L200, advanced L300): after L100 it offers L200 the following month and L300 the month after. The recommendation appears in the internal slide description and notes, is not scheduled or counted in PDc, and stays off the customer slide.
- Estimates one preparation day / 1 PDc per assigned trainer for the plan, not per class. Final prep duration and PDc must be confirmed with the MTTM. Estimates are not approved system totals.
- Prefers one main trainer for the plan and adds a second main trainer when the first lacks a required qualification, so together they cover every class. Qualified Preferred has the highest priority, then Qualified Ready; Qualified Validate with Trainer is a low-priority option that needs a validation gate.
- For GCC, GCC High and DoD, prioritizes qualified, available trainers on Gauthier Choquet's team, using the wider AMS bench when needed. Team membership does not establish access or clearance.

The plugin also includes read-only catalog and MTT class lookup skills and an internal HTML delivery-report builder. Outputs are drafts for human review; the plugin does not book, register, submit or send them.

## Try it

Attach authorized customer notes and specify the desired outcome, audience, tenant environment, delivery language, dates, time zone and constraints where known. For example:

```text
Use Signal-led Customer Skilling to draft a skilling plan from the attached notes.
Show the proposed sessions, open questions and an internal delivery plan.
```

For HTML instead of the default PowerPoint deck, explicitly add:

```text
Generate the skilling plan slides as an HTML file instead of PowerPoint.
```

The HTML contains a customer-facing page and an internal-only page and notes. Do not share the whole HTML file with customers; review and export only the customer-facing page, subject to your organization's sharing rules.

## Install

See the [installation and usage guide](INSTALL.md) or the [online guide](https://true-while.github.io/signal-led-customer-skilling/).

[Download the latest plugin ZIP](https://github.com/true-while/signal-led-customer-skilling/releases/latest/download/signal-led-customer-skilling.zip) or browse [all releases](https://github.com/true-while/signal-led-customer-skilling/releases).
