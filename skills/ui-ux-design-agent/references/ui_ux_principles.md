# UI/UX Principles — A Reference Guide for Software Engineers

**Version:** 1.3.0  
**Status:** Active  
**Audience:** Software engineers, QA engineers, technical designers  
**Derived from:** Norman (*The Design of Everyday Things*), Krug (*Don't Make Me Think*), Shneiderman (*Designing the User Interface*), Garrett (*The Elements of User Experience*), Cooper (*About Face 4*), Wathan & Schoger (*Refactoring UI*), Hartson & Pyla (*The UX Book*), Frost (*Atomic Design*), Material Design 3, WCAG 2.2 AA

---

## 0. About This Document
This guide states UI/UX rules as testable requirements, not opinions. Every rule has:
- A stable ID (never reused, never renumbered).
- A statement that can be verified in review or by tooling.
- A rationale where it is not self-evident.

Rules are grouped by scope and are designed to be applied, audited, and migrated independently. Section 11 defines how new rules are introduced and how they reach existing implementations.

**Automatic application (1.2.0):** Section 14 defines a mandatory requirements-to-UI workflow and process gates that force every principle to be considered before implementation begins. Checklists in §12 act as release gates. Decision tables (especially E-1) and the state matrix (U-3) are the primary mechanical enforcement points. Tooling recommendations in §9 and drift audits (G-7) close the loop so principles are applied by process and verification rather than by memory.

**Layered specification model (new in 1.3.0):** Section 15 defines the 6-layer UI specification model (Information Architecture, Interface Structure, Interaction Model, Visual Design, Behavioural Rules, and Visual Representation) with preferred notations, cross-layer authority rules, and starter templates.

---

## 1. Precedence, Scope, and Interpretation

### 1.1 Precedence order
When two rules appear to conflict, the higher-precedence rule wins:

| Rank | Source | Example |
| --- | --- | --- |
| 1 | Legal, compliance, and accessibility requirements | WCAG 2.2 AA, platform accessibility contracts |
| 2 | Platform rules (§4, §5, §6) for the platform being built | Android back-navigation contract |
| 3 | General principles (§2) | Feedback, consistency, error tolerance |
| 4 | Element-selection rules (§7) | Radio group vs. select |
| 5 | Visual style preference | Brand color, shadow, motion flavor |

### 1.2 Conflict handling
If two rules of equal precedence conflict, or if a lower-precedence rule must be broken for a platform reason, the decision must be recorded as a Decision Record (§11.2). An undocumented override is a defect, not a decision.  
**Exception:** Project-specific user evidence (e.g., usability testing, analytics, A/B testing) can justify overriding a general principle (§2), provided it is formally recorded in a Decision Record with the supporting data.

### 1.3 Rule status vocabulary
| Status | Meaning |
| --- | --- |
| Active | Must be followed |
| Deprecated | Still valid but scheduled for removal; migration path exists |
| Superseded by `<ID>` | Replaced; the new ID governs |
| Retired | No longer applies |

---

## 2. Basic Concepts and Principles
These apply to every platform and every component.

- **P-1 Perceived affordance:** An element must look like what it does. Clickable elements must look clickable; disabled elements must look disabled; draggable elements must look draggable.  
  *Verify:* A first-time user can predict the element's behavior from its appearance alone.
- **P-2 Informative feedback:** Every user action produces immediate, visible feedback about what happened and what will happen next.  
  *Verify:* No action is silent — including failed, slow, and no-op actions.
- **P-3 Consistency and predictability:** Similar things look and behave similarly; different things look and behave differently. Platform conventions are followed unless a documented, task-specific reason justifies breaking them.  
  *Verify:* The same action on two screens produces the same result and the same visual signal.
- **P-4 Error tolerance and recovery:** Prevent errors where possible. When errors occur, state the cause in plain language and offer a recovery path. An error code is not an error message.  
  *Verify:* Every error surface answers "what happened?" and "what do I do now?"
- **P-5 Reduce short-term memory load:** Show context, defaults, and previously entered values. Users must not have to remember information from a previous screen, dialog, or session step.  
  *Verify:* A user can complete a multi-step flow without navigating backward to retrieve data.
- **P-6 User control and freedom:** Every multi-step or destructive flow has a clearly marked exit (Cancel, Back, Undo, Skip).  
  *Verify:* No flow traps the user without a way out.
- **P-7 Progressive disclosure:** Show what the current task needs; reveal advanced options on demand.  
  *Verify:* The first view contains the primary task and nothing that is only needed in rare cases.
- **P-8 Explicit over implicit:** State what will happen before it happens — especially for destructive, costly, or irreversible actions. Never rely on users inferring intent from layout alone.  
  *Verify:* Irreversible actions are labeled with their consequence, not with "OK".
- **P-9 User-centered priority:** Task success outranks visual novelty. When the two conflict, the task wins.  
  *Verify:* No decorative element blocks, delays, or competes with the primary task.
- **P-10 Accessibility as correctness:** Semantic structure, keyboard operation, focus order, contrast, and text scaling are part of the component contract, not a later phase. See §10.  
  *Verify:* Every feature passes the §10 baseline before release.
- **P-11 Motion has meaning:** Animation communicates state change, spatial relationship, or progress. Decorative motion is removed. All motion respects reduced-motion preferences.  
  *Verify:* Every animation can be named by the state change it communicates.
- **P-12 Reversibility by default:** Prefer reversible actions (Undo) to confirmation dialogs for non-destructive operations. Reserve confirmations for irreversible or costly actions.  
  *Verify:* Confirmation dialogs exist only where Undo is impossible.
- **P-13 Evidence-based design:** UI/UX decisions must be grounded in project-specific evidence (user research, usability testing, analytics, or A/B testing) when available.  
  *Verify:* Component choices or flow deviations are linked to a research insight, analytics metric, or documented user feedback.

---

## 3. Tools and UI Elements

### 3.1 Component taxonomy (U-1)
Every UI element belongs to exactly one job family. Choose the element by its job, not by its appearance.

| Family | Purpose | Examples |
| --- | --- | --- |
| Action | Perform an operation | Button, icon button, menu item |
| Selection | Choose a value | Checkbox, radio, switch, select, combobox, slider |
| Navigation | Move between locations | Tab, nav bar, breadcrumb, drawer, link |
| Disclosure | Reveal more content | Accordion, disclosure triangle, "show more" |
| Data display | Present content | Table, list, card, badge, chart |
| Feedback | Report status | Alert, toast, progress, empty state, skeleton |
| Overlay | Temporarily cover content | Modal, dialog, popover, tooltip, bottom sheet |

### 3.2 Control anatomy (U-2)
Every interactive component defines its anatomy explicitly: container, label, icon/prefix, value area, helper text, error slot, and optional countdown or progress indicator. Anatomy is documented once in the design system and reused; screens do not re-invent it.

### 3.3 Mandatory state matrix (U-3)
A component is incomplete until every applicable state is defined and visually distinct.

| State | Required | Notes |
| --- | --- | --- |
| Default | Yes | Resting appearance |
| Hover | Desktop/web | Must not be the only affordance cue |
| Pressed / Active | Yes | Immediate feedback |
| Focused (keyboard) | Yes, all platforms | Visible focus ring; never suppressed |
| Disabled | Yes | Must be visually distinct and non-interactive, and must explain why on hover/focus where possible |
| Loading | Where async | Progress indicator; control locked or queued |
| Selected | Where applicable | Distinct from focused |
| Error | Forms/validation | Paired with text, never color alone |
| Read-only | Where applicable | Distinct from disabled: readable, focusable, not editable |

*Verify:* Reviewers can name the visual treatment for every applicable state.

### 3.4 Design tokens are the contract (U-4)
Colors, spacing, typography, radius, elevation, and motion durations are named by role, not by value.  
**Correct:** `text-muted`, `danger-bg`, `space-md`, `radius-sm`, `duration-fast`  
**Incorrect:** `gray-500`, `#3B82F6`, `8px`, `12px`  
*Rationale:* Role-based tokens are what make §11 propagation mechanical.

### 3.5 No hard-coded visual values (U-5)
Screens must not contain raw hex colors, arbitrary font sizes, or magic spacing numbers. Any such value is a token gap and must be fixed by adding or correcting a token, not by patching the screen.

---

## 4. Client/Server UI Principles
Applies to desktop/thick clients and any UI backed by a remote source of truth.

- **CS-1 Separate presentation from domain logic:** Use MVC, MVP, or MVVM. UI state and server state must be independently testable and independently replaceable.
- **CS-2 Never trigger an operation the server is not certain to accept:** Optimistic UI is permitted only when the client can prove the operation will succeed. Otherwise the action is not enabled.
- **CS-3 Errors are a structured contract:** The server returns structured errors: stable code, field association, human-readable message, retry hint (`retry_after`), and correlation ID. The client renders by code, never by parsing prose. Contributes to P-4.
- **CS-4 Local state survives disconnection:** Drafts, pending mutations, and user selections are persisted locally and reconciled on reconnect. "Request failed" without a recovery path is not an error strategy.
- **CS-5 Keyboard and focus are first-class:** Tab order follows reading order. Focus is restored to the triggering element after a dialog closes. Focus is always visible. Contributes to P-10.
- **CS-6 Long operations are cancellable and resumable:** Any operation exceeding a short threshold shows progress and offers Cancel. Where possible, cancellation resumes from the last completed unit rather than restarting.
- **CS-7 Stale data is labeled:** Show freshness (timestamp or "last updated"). Auto-refresh must not silently overwrite values the user is currently editing.

---

## 5. Web UI Principles

- **W-1 Semantic HTML first, ARIA second:** Use native elements for their intended purpose (`<button>`, `<form>`, `<label>`, `<select>`, `<fieldset>`/`<legend>`, `<nav>`, `<main>`). Use WAI-ARIA only where native semantics are insufficient, and keep ARIA state (`aria-expanded`, `aria-selected`, `aria-current`) synchronized with the DOM at all times. Contributes to P-10.
- **W-2 Responsive and zoom-safe by default:** Layout adapts to viewport width and zoom. At 200% text size and at 320 CSS px width, content reflows without horizontal scrolling or clipping.
- **W-3 Progressive enhancement:** Core content and core actions remain usable when CSS or advanced JavaScript fails. Build the baseline first, then layer enhancement.
- **W-4 DOM order equals visual order:** Never reorder controls with CSS in a way that diverges from DOM order. Keyboard and screen-reader users must receive the same sequence as sighted pointer users.
- **W-5 No implicit submission on selection change:** Changing a `<select>`, radio, or checkbox must not submit the form. Submission requires an explicit action. Contributes to P-8.
- **W-6 Links navigate; buttons act:** A navigation control is an `<a>` with a real `href`; a control that performs an action is a `<button>`. Do not swap them for styling convenience.
- **W-7 URL is state:** Navigable state (filters, tabs, pagination, expanded panels of interest) is reflected in the URL so it is shareable, bookmarkable, and restorable by Back/Forward.
- **W-8 Never suppress focus outlines:** Focus indicators may be restyled to match the system but must remain clearly visible at all times. `outline: none` without a replacement is a defect.
- **W-9 Labels are permanent:** Floating labels and placeholders may be used as additional cues, but a persistent visible label must exist for every input. Placeholder text is not a label.

---

## 6. Android UI Principles
Grounded in Material Design 3 and the Android platform navigation and accessibility contract.

- **A-1 NavigationBar for 3–5 top-level destinations (compact width):** Fewer than 3 or more than 5 top-level destinations use a different pattern: navigation rail (expanded width), navigation drawer, or hierarchical navigation.
- **A-2 Inherit the M3 theming subsystems:** Color scheme, typography, and shape come from the theme. Screens do not override them ad hoc. Contributes to U-4.
- **A-3 Elevation is tonal, not shadow-only:** Use tonal elevation and shadow elevation together. Do not simulate depth with arbitrary drop shadows.
- **A-4 Touch targets and focus are mandatory:** Interactive elements meet the platform minimum touch target (48dp), and keyboard/D-pad focus is clearly visible on every interactive element.
- **A-5 Back never traps the user:** The system Back action follows the hierarchical contract. Back must not exit the app from a deep flow without either preserving state or warning the user.
- **A-6 Edge-to-edge and insets are handled:** Content respects system bars, cutouts, and the keyboard. Interactive elements are never obscured by system UI or the IME.
- **A-7 One primary action per screen area:** The most prominent action is the one the screen exists for. Secondary actions are visually subordinate. Contributes to E-10.
- **A-8 Predictive back and gesture conflicts are tested:** Custom gestures must not conflict with system gestures. Test on gesture navigation, 3-button navigation, and with large text enabled.

---

## 7. Choosing the Right UI Element
Selection is driven by option count, choice semantics, and persistence of effect — never by visual resemblance alone.

### 7.1 Selection decision table (E-1)
| Situation | Use | Do not use | Rule |
| --- | --- | --- | --- |
| Exactly 1 binary choice, applied immediately, standalone | Switch | Radio button | A single radio button cannot be deselected — it is the wrong semantic |
| Binary choices submitted later, or inside a list | Checkbox | Switch | Checkbox implies "pending change", switch implies "takes effect now" |
| 2–5 mutually exclusive options, space available | Radio group | Select | All options visible; faster to scan |
| 6–9 mutually exclusive options | Select | Radio group | Conserves vertical space |
| 10+ options, or dynamic/remote options | Combobox with search | Plain select | Search beats scrolling |
| One action on the current screen | Button | Link, tab | Buttons act |
| Moving to another location | Link or nav item | Button | Links navigate |
| Switching between peer content areas | Tabs or segmented control | Dropdown | The shape must signal "view switch", not "form value" |
| Destructive, irreversible action | Button with destructive styling + explicit confirmation | Plain button, "OK" label | P-8: state the consequence |
| Non-destructive action that can be undone | Button + Undo affordance | Confirmation dialog | P-12: prefer Undo |

### 7.2 Element-selection rules
- **E-2 Semantic fit:** Choose by user intent, state semantics, and layout ownership. Visual similarity is not sufficient justification to reuse a component.
- **E-3 Never use a single radio button:** If there is one option, use a checkbox or switch, or state it as plain text.
- **E-4 Icon-only controls require an accessible name:** No icon-only button ships without a label (visible or programmatic) and a tooltip where hover exists.
- **E-5 Prefer visible options over hidden ones:** Use a disclosure pattern (select, menu) only when space or count requires it.
- **E-6 One primary action per screen area:** If two actions carry equal top emphasis, the screen has no primary action.
- **E-7 Disabled controls must explain themselves:** A disabled control that gives no reason on hover/focus must instead be enabled with validation feedback, or replaced with explanatory text.
- **E-8 Never use color as the only signal:** Pair color with text, icon, or shape (see AC-4).
- **E-9 Defaults must be safe:** The default value must be the least harmful or most common choice, never the most destructive one.
- **E-10 Tabs are for views, not form values:** A value that will be submitted belongs in a selection control.

---

## 8. UML and ASCII Diagrams
Diagrams are part of the specification, not decoration. Produce the relevant diagram before implementing any non-trivial component or flow.

### 8.1 Component/screen state machine (UML state diagram)
The single most valuable diagram for UI work: it exposes missing states and illegal transitions.
```text
┌──────────────┐
│         Idle │
└──────┬───────┘
 submit│
       ▼
 ┌──────────────┐  success  ┌───────────────┐
 │      Loading ├──────────▶│  Success      │
 └──────┬───────┘           └───────────────┘
 failure│ cancel
        ▼
     ┌─────────┐ retry
┌───▶│ Error   ├──────┐
│    └──────┬──┘      │
│    dismiss│         │
│           ▼         │
│    ┌──────────────┐ │
└────┤     Idle     │◀┘
     └──────────────┘
```
Rule: Every component with async behavior documents its states and transitions using U-3's state names. Unreachable states are removed; missing transitions are defects.

### 8.2 User flow (UML activity diagram)
Decision points and parallel paths are modeled explicitly. This is where "what if the user cancels here?" becomes visible.
```text
[Start] ─▶ [Show form] ─▶ <client valid?> ──no──▶ [Inline error] ──▶ [Show form]
                             │ yes
                             ▼
                   [Submit request] ─▶ <server OK?> ──no──▶ [Error + retry] ─▶ [Show form]
                                          │ yes
                                          ▼
                                   [Success state]
```

### 8.3 Component anatomy
```text
┌──────────────────────────────────────────┐
│ [icon] Label               [×]           │ container
│ ┌──────────────────────────────────────┐ │
│ │ Value text                   [▾]     │ │ value area / prefix / suffix
│ └──────────────────────────────────────┘ │
│ Helper text                              │ helper / error slot
│ ⚠ Error text (paired with icon + color)  │
└──────────────────────────────────────────┘
```

### 8.4 Navigation map
```text
[Home] ──▶ [Search results] ──▶ [Item detail] ──▶ [Edit]
  │                                  │
  └──▶ [Settings] ──▶ [Profile]      └──▶ [Share sheet]
```
Rule: Back behavior must be derivable from this map for every node (see A-5).

### 8.5 Design-system dependency chain (for propagation, §11)
```text
Tokens ──▶ Theme ──▶ Components ──▶ Patterns ──▶ Screens ──▶ Applications
   ▲          ▲            ▲             ▲            ▲            ▲
   └──────────┴────────────┴─────────────┴────────────┴────────────┘
   change propagates one layer at a time, versioned at each step
```

---

## 9. Free Tools and Libraries

### 9.1 Design and prototyping
| Tool | Cost | Use |
| --- | --- | --- |
| Figma | Free tier | Source of truth for components and handoff |
| Penpot | Open source / self-hostable | Free alternative with native W3C design tokens |
| Lunacy | Free (macOS, Windows, Linux) | Desktop design tool |
| Excalidraw | Free | Quick flow and wireframe diagrams |

### 9.2 Component development and documentation
| Tool | Cost | Use |
| --- | --- | --- |
| Storybook | Open source | Develop and document components in isolation; state matrix catalogue |
| Chromatic | Free tier | Visual regression testing of Storybook |
| Docusaurus / VitePress | Open source | Design-system documentation site |

### 9.3 Design tokens
| Tool | Cost | Use |
| --- | --- | --- |
| Tokens Studio | Free tier | Token management and sync to code |
| Style Dictionary | Open source | Token transformation to platform formats |
| Penpot tokens | Open source | Native W3C token support |

### 9.4 Open-source component libraries
| Library | Stack | Notes |
| --- | --- | --- |
| shadcn/ui | React + Tailwind | Copy-paste, accessible, no runtime dependency |
| Radix UI | React | Unstyled accessible primitives |
| React Aria (Adobe) | React | Accessibility-first hooks and components |
| Mantine | React | 120+ components and hooks, MIT |
| Chakra UI | React | Accessible component system |
| Flowbite | Tailwind | Tailwind-based components |
| Untitled UI React | React + Tailwind + React Aria | Open-source collection |
| Material Components for Android | Android | M3 reference implementation |

### 9.5 Verification and QA
| Tool | Cost | Use |
| --- | --- | --- |
| axe DevTools / axe-core | Free | Automated accessibility checks in CI |
| Lighthouse | Free | Accessibility and performance audits |
| Color blindness simulators | Free | Protan/deutan/tritan checks |
| ESLint jsx-a11y | Open source | Accessibility lint in CI |
| Design-token lint / drift audit scripts | Build in-house | Enforce U-5 and report drift (§11.7) |

---

## 10. Accessibility Baseline (Cross-Cutting)

Applies to every platform and outranks all other rules (§1.1).

* **AC-1 Contrast:** 4.5:1 for normal text, 3:1 for large text and UI component boundaries, per WCAG 2.2 AA.
* **AC-2 Keyboard:** Every interactive element is reachable and operable by keyboard, with a visible focus indicator.
* **AC-3 Focus order:** Focus order matches reading order (see W-4).
* **AC-4 Not color alone:** Color is never the sole carrier of meaning (see E-8).
* **AC-5 Text scaling:** Content remains usable at 200% text size without loss of content or function.
* **AC-6 Target size:** Interactive targets meet WCAG 2.2 minimum target size; platform minimums apply where larger (A-4).
* **AC-7 Names and roles:** Every control has a programmatic name and correct role; state is exposed programmatically (`aria-*`, native state).
* **AC-8 Motion:** Respect reduced-motion preferences (see P-11).
* **AC-9 Timeouts:** Any time-limited interaction warns the user and allows extension.
* **AC-10 No seizure-inducing content:** No flashing above the WCAG threshold.

---

## 11. Propagation and Evolution of Rules

This is the part most UI guides omit. The rules below make updates mechanical and auditable rather than dependent on memory or goodwill.

### 11.1 Single source of truth in tokens and components (G-1)
Every visual decision lives in a token or a component. A hard-coded hex, font size, or spacing value in a screen means the system has already failed; replacing hard-codes with tokens is the first migration task.

### 11.2 Change impact is enumerated before it is applied (G-2)
Before modifying a shared token or component, list every screen and code location that uses it. A "small" change to a shared piece must never silently redesign twenty screens. Record the decision in a Decision Record (context, rule IDs affected, migration path, owner, date).

### 11.3 Version the design system with SemVer and a changelog (G-3)
- **MAJOR:** breaking change — requires migration note and, where mechanical, a codemod.
- **MINOR:** backward-compatible additions.
- **PATCH:** backward-compatible fixes.

### 11.4 Ship a codemod for every mechanical breaking change (G-4)
Renamed props, moved imports, and deprecated tokens are migrated by script (e.g. `jscodeshift` for JS/TS, PostCSS plugins for CSS, scripted resource renames for Android). Upgrades must be a command, not a sprint.

### 11.5 Track version distribution (G-5)
Maintain a dashboard showing which design-system version every application runs. Fragmentation that cannot be seen cannot be fixed.

### 11.6 Deprecation has a window and an owner (G-6)
Every deprecated item states: the superseding item, the migration path, the removal version, and the responsible owner. "No codemod, no SLA, no MAJOR cadence" is the pattern that produces permanent deprecation paralysis.

### 11.7 Audits report; they do not fix (G-7)
A drift audit reports loose colors, one-off components, missing states, and screens that diverge from the system. It must not silently modify code; fixes go through G-2 and G-4.

### 11.8 New rules enter the system once, then propagate by version (G-8)
When a new UI/UX development arrives:
1. Add it to the token set or component contract.
2. Release it as a new version with a changelog entry.
3. Migrate affected applications through G-2 → G-4 → G-6.

### 11.9 Rule lifecycle (G-9)
```text
Proposed ──▶ Active ──▶ Deprecated ──▶ Superseded / Retired
            │            │ │
            └─ review ───┘ └─ migration path exists before deprecation is allowed
```
A rule may not be deprecated without a migration path. A rule may not be retired while it is still referenced by an Active application version.

### 11.10 Rule IDs are immutable (G-10)
IDs are never renumbered or reused. Changed meaning requires a new ID and a Superseded by note on the old one. This keeps each historical reference resolvable.

---

## 12. Checklists and Templates

These checklists are process gates. A component or screen is not ready for review or merge until every applicable item is checked and the corresponding evidence (Storybook story, Decision Record, accessibility scan result, diagram, and §15 layer artifacts) is attached.

### 12.1 Component Definition of Done

- Job family identified (§3.1) and element choice justified (§7)
- Anatomy documented (§3.2)
- Complete state matrix defined (U-3)
- Token-only styling; no hard-coded values (U-4, U-5)
- Accessible name, role, and state exposed (AC-7)
- Keyboard operation and visible focus verified (§2 P-10, W-8)
- Contrast verified (AC-1)
- 200% text scale verified (AC-5)
- Motion respects reduced-motion (P-11)
- Error and empty states designed (P-4)
- Storybook entry with all states (§9.2)
- Requirements-to-principle mapping completed (§14.2)
- Applicable §15 layer specs linked (Layers 2–6 as relevant)

### 12.2 Screen Definition of Done
- One primary action (E-6)
- Exit path exists for every multi-step flow (P-6)
- Back behavior matches the navigation map (§8.4)
- Stale data labeled where applicable (CS-7)
- Loading, empty, error, and success states all designed
- DOM/visual order match (W-4)
- Requirements-to-principle mapping completed (§14.2)
- User flow diagram produced for any multi-step path (§8.2)
- All 6 §15 layers linked or explicitly marked N/A with rationale

### 12.3 State matrix template

| Component | Default | Hover | Pressed | Focused | Disabled | Loading | Selected | Error | Read-only |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| | | | | | | | | | |

### 12.4 Decision Record template (G-2)

```text
Title: <short decision name>
Date: YYYY-MM-DD
Owner: <name>
Rule IDs affected: <list>
Context: <why the decision is needed>
Options considered: <list with brief pros/cons>
Decision: <chosen option>
Evidence: <link to research, analytics, usability finding, or platform constraint>
Migration path: <how existing screens/components will be updated>
Review date: <when this decision should be re-examined>
```

---

## 13. Glossary
| Term | Meaning |
| --- | --- |
| Affordance | A property that signals how an object can be used |
| Design token | A named, role-based design value (color, spacing, typography, radius, motion) |
| Disclosure | Showing more content on demand |
| Drift | Divergence between an implementation and the design system |
| Focus indicator | Visible mark showing which element has keyboard focus |
| Progressive disclosure | Revealing complexity only when needed |
| Progressive enhancement | Core experience works first; enhancements layer on top |
| State matrix | The complete set of visual states a component must define |
| SemVer | MAJOR.MINOR.PATCH versioning |
| Codemod | A script that mechanically rewrites source code during migration |
| Process gate | A checklist or review step that must pass before the next phase of work is allowed |
| Requirements-to-principle mapping | Explicit linkage of each product requirement to the principle IDs that govern its UI realization |
| Specification layer | One of the six scoped artifacts in §15 that separates navigation, structure, interaction, tokens, rules, and visual representation |

---

## 14. Automatic Application from Requirements (1.2.0)

Principles are applied automatically only when the design process itself forces their consideration. The workflow below is mandatory for any non-trivial UI work. It turns the rest of this document into an executable procedure rather than a reference that can be skipped.

### 14.1 Requirements intake gate (R-1)
Before any wireframe, component selection, or implementation begins:

1. List every functional and non-functional requirement that affects the UI.
2. Tag each requirement with the primary principle IDs that constrain it (from §2, §4–§7, §10, §15).
3. Identify the platform(s) so the correct platform section (§4, §5, or §6) is in scope.
4. Record any known evidence (user research, analytics, accessibility audits) that will be used under P-13.
5. Produce or update the navigation map (§8.4) and, for multi-step flows, the user-flow diagram (§8.2).

No design work proceeds until the intake gate is complete and attached to the ticket or design brief.

### 14.2 Requirements-to-principle mapping (R-2)
For every requirement create a short mapping entry:

```text
Requirement: <ID or short statement>
Primary principles: <P-x, E-y, AC-z, L-n, …>
Element family (U-1): <Action | Selection | …>
Chosen control (E-1): <specific component>
States required (U-3): <list>
Accessibility baseline items (AC-1…10) that apply: <list>
Exit / recovery path (P-6, P-4, P-12): <description>
Evidence or Decision Record: <link or “none — default principle applied”>
```

This mapping is reviewed at the same time as the component or screen Definition of Done (§12). Missing mappings are treated as defects.

### 14.3 Element selection is forced by the decision table (R-3)
When a selection or action control is needed, the designer or engineer must walk the E-1 decision table and record the row that was applied. Visual preference alone is never a valid reason to choose a different control; any deviation requires a Decision Record (G-2) citing P-13 evidence or a higher-precedence platform rule.

### 14.4 State matrix is a hard gate (R-4)
No component is accepted into the design system or into a feature branch until its U-3 state matrix is complete and each state has a named visual treatment (token or component variant). Storybook (or equivalent) must show every state. Incomplete matrices block merge.

### 14.5 Accessibility is not a later phase (R-5)
Every item in §10 is checked as part of the component and screen Definitions of Done. Automated tools (§9.5) run in CI; failures are blocking. Manual verification of keyboard path, focus order, and reduced-motion behavior is required for any new interactive pattern.

### 14.6 Process summary (enforcement flow)

```text
Requirements
    │
    ▼
R-1 Intake gate (principles tagged, §15 L-1 IA & diagrams started)
    │
    ▼
R-2 Mapping (requirement → principle IDs → element family)
    │
    ▼
§15 Layer authoring (L-2 YAML structure, L-3 State/IFML, L-5 rules, L-4 tokens, L-6 Figma)
    │
    ▼
R-3 E-1 decision table → concrete control
    │
    ▼
R-4 U-3 state matrix + anatomy (U-2)
    │
    ▼
Token-only implementation (U-4, U-5)
    │
    ▼
§12 Definition of Done (component + screen + §15 links)
    │
    ▼
CI: a11y lint, contrast, token drift, schema/rule validation, Storybook states
    │
    ▼
Release / merge
```

Any step that is skipped produces a defect that must be fixed before the next step is allowed. Overrides of general principles require a Decision Record with evidence (P-13 + G-2).

### 14.7 Continuous enforcement after release (R-6)
- Drift audits (G-7) run on a regular cadence and report screens that no longer match the current design-system version, contain hard-coded values, or have diverged from their §15 layer specs.
- Version distribution dashboard (G-5) makes fragmentation visible.
- New product requirements re-enter at R-1; they do not bypass the mapping.

This closed loop ensures that principles are applied at the moment of design and remain applied as the system evolves.

---

## 15. Six-Layer UI Specification Model (New in 1.3.0)

Separates UI specifications into six scoped layers so navigation, layout, interaction, styling, rules, and visual mock-ups can be authored, reviewed, diffed, and audited independently.

### 15.1 Layer matrix and preferred notations

| Layer | Name | Purpose | Preferred notation |
| --- | --- | --- | --- |
| 1 | Information Architecture | Screens, sections, navigation | YAML + Mermaid |
| 2 | Interface Structure | Layouts, containers, components | Declarative YAML |
| 3 | Interaction Model | Events, actions, transitions | State Machines / IFML |
| 4 | Visual Design | Colours, typography, spacing | Design Tokens |
| 5 | Behavioural Rules | Validation, permissions, conditions | Declarative rules |
| 6 | Visual Representation | Wireframes, mock-ups, prototypes | Figma |

### 15.2 Layer rules
- **L-1 IA is the navigation contract:** Screen identifiers, sections, routes, and back/exit paths are declared in YAML and visualized with Mermaid; implementation routes must match.
- **L-2 Structure is declarative and logic-free:** Declarative YAML defines layout slots, containers, and component references (U-1/U-2) without embedding validation predicates or raw token literals.
- **L-3 Interactions map to explicit states:** Events, actions, guards, and transitions are modeled via State Machines or IFML and align with U-3 states and CS-2/CS-3 contracts.
- **L-4 Tokens govern visual design:** Layer 4 enforces U-4 and U-5; raw colors, font sizes, and spacing values are prohibited in layers 1–6.
- **L-5 Rules are centralized and deterministic:** Validation schemas, permissions, and conditional visibility/enablement are authored as declarative rules and referenced by ID from Layers 2–3.
- **L-6 Figma is a derived representation, not an override:** Figma artifacts illustrate wireframes, mock-ups, and prototypes; conflicts with §10 accessibility, §11 G-1 tokens, or Layer 5 rules are resolved in favor of the governing specification or a documented Decision Record (G-2).

### 15.3 Starter templates

#### Layer 1 — Information Architecture (YAML + Mermaid)
```yaml
ia_version: 1
app: example-app
screens:
  - id: item-detail
    route: /items/:id
    sections: [header, summary, actions]
    exit_route: /items
```
```mermaid
flowchart LR
  Items["/items"] --> Detail["/items/:id"]
  Detail --> Edit["/items/:id/edit"]
```

#### Layer 2 — Interface Structure (Declarative YAML)
```yaml
view: item-detail
layout:
  type: stack
  gap_token: space-md
  slots:
    - slot: header
      component: PageHeader
      props_ref: item-detail-header
    - slot: actions
      component: ActionBar
      primary_action: edit-item
```

#### Layer 3 — Interaction Model (State Machine / IFML)
```text
stateMachine: item-detail-save
initial: Idle
states:
  Idle:
    on:
      SAVE_CLICKED: { guard: "canEdit && isValid", target: Loading }
  Loading:
    on:
      SAVE_OK: { target: Success }
      SAVE_ERR: { target: Error, action: "renderStructuredError(CS-3)" }
  Error:
    on:
      RETRY_CLICKED: { target: Loading }
      DISMISS_CLICKED: { target: Idle }
```

#### Layer 5 — Behavioural Rules (Declarative rules)
```yaml
rules:
  - id: rule.item.can_edit
    kind: permission
    condition: "user.role in ['editor', 'admin'] && !item.isLocked"
    on_fail:
      ui_behavior: disable_with_reason
      reason_key: "errors.item.locked_or_unauthorized"
  - id: rule.item.title_required
    kind: validation
    field: title
    condition: "length(trim(value)) >= 3"
    error_code: "VALIDATION_TITLE_MIN_LENGTH"
```

---

**Changelog for 1.3.0**
- Added §15 Six-Layer UI Specification Model with rules L-1 through L-6, the 6-layer notation table, and starter templates for Layers 1, 2, 3, and 5.
- Updated §12 checklists, §13 glossary, and §14.6 enforcement flow to require 6-layer artifact traceability and drift checking.
- Explicitly scoped Layer 6 (Figma) as a derived representation governed by Layer 4 tokens, Layer 5 rules, §10 accessibility, and G-1/G-2.