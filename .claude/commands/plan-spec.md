---
description: Generate a detailed implementation plan from a spec file into the _plans/ directory. Explores the codebase, analyzes the spec, and produces a structured plan with steps, file lists, agent delegation, and verification criteria.
argument-hint: <path-to-spec-file>
allowed-tools: Read, Glob, Grep, Agent(Explore), Agent(Plan), Write, Bash(mkdir:*), Bash(ls:*)
---

# Plan Spec — Implementation Plan Generator

You receive a spec file as input. You must produce a detailed implementation plan in `_plans/`.

**Spec source:** $ARGUMENTS

---

## Phase 1 — Read and understand the spec

1. **Read the spec** provided in `$ARGUMENTS` in full
2. **Identify**:
   - User stories covered (US-XXX)
   - Acceptance criteria
   - Functional and non-functional requirements
   - Scope (in/out)
   - Design context (layout, colors, components)

## Phase 2 — Codebase exploration (PARALLEL)

Launch **up to 3 Explore agents in parallel** to analyze the BookMe codebase:

### Agent 1 — Structure and existing files
- Check if stub files already exist for this feature (in `features/`)
- List GoRouter routes already defined in `config/routes/app_router.dart`
- Check route names in `config/routes/route_names.dart`
- Identify existing relevant providers in `features/*/providers/`

### Agent 2 — Shared components and theme
- List all available `Bm*` components in `shared/widgets/`
- Read theme files: `config/theme/app_colors.dart`, `app_text_styles.dart`, `app_dimensions.dart`
- Identify which existing components can be reused
- Identify which new components need to be created

### Agent 3 — i18n and dependencies
- Check existing translation keys in `l10n/app_fr.arb` and `app_en.arb`
- Identify missing keys to add
- Check `pubspec.yaml` for required dependencies (e.g., shared_preferences, etc.)
- Read referenced user stories in `userStories/` if they exist

## Phase 3 — Plan elaboration

From the collected information, build the plan using this exact structure:

```markdown
# Implementation Plan — [Feature Title]

**Spec source:** `[spec path]`
**User stories:** [US-XXX + US-YYY]
**Branch:** `[current or suggested branch]`

---

## Context

[2-3 sentences explaining why this feature is being implemented and what the goal is]

---

## Current code state

| Element | Status | File |
|---|---|---|
| [element] | OK / Placeholder / To create / Missing | [relative path from lib/] |

---

## Implementation steps

### Step N — [Short title]

- [ ] [Concrete action]
- [Details: layout, props, logic, etc.]
- [Agent delegation if applicable]

[Repeat for each step]

---

## Files to create / modify

### New files
| File | Description |
|---|---|

### Files to modify
| File | Modification |
|---|---|

### Read-only files (reference)
- [list of files to consult but not modify]

---

## Agent delegation

| Agent | Tasks |
|---|---|
| **design-ui** | [UI tasks] |
| **nanobana-expert** | [image tasks if applicable] |
| **flutter-expert** | [logic/providers/tests tasks] |

---

## Verification

1. `flutter analyze` — zero errors
2. `flutter test` — all tests pass
3. [Feature-specific manual tests]
4. [Dark/light mode, i18n checks, etc.]

---

## Recommended execution order

[Optimal step sequence with dependencies]
```

## Phase 4 — Write the plan file

1. Create the `_plans/` directory if it doesn't exist
2. Derive the plan file name from the spec name (e.g., `splash-onboarding.md` → `_plans/splash-onboarding.md`)
3. Write the complete plan to this file
4. Display a short summary to the user:

```
Plan created: _plans/[name].md
Feature: [title]
Steps: [count]
Files to create: [count]
Files to modify: [count]
```

## Important rules

- **Do not implement** — This skill produces ONLY the plan, never code
- **Respect the BookMe architecture** (config → core → data → services → shared → features)
- **Identify existing components** before proposing new ones
- **All UI work must be delegated** to the `design-ui` agent in the plan
- **All image generation** must be delegated to the `nanobana-expert` agent
- **All user-facing strings** must go through ARB files (i18n)
- **Max ~100 lines per file** — plan for splitting if necessary
- **Const constructors** everywhere
- Checkboxes `- [ ]` allow progress tracking
