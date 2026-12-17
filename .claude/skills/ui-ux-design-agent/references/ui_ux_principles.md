# UI/UX Principles — Complete Reference

**Version:** 2.1  
**Updated:** 2026-12-17  
**Status:** Design and implementation reference

A platform-agnostic reference for designing, implementing, evaluating, and governing software interfaces. It covers the inventory of UI elements, excellent design practice, widget selection, screen composition, design systems, interaction contracts, professional desktop applications, accessibility, internationalisation, operational resilience, AI interfaces, and quality assurance.

---

## Table of Contents

1. [Purpose and Scope](#1-purpose-and-scope)
2. [Part A — Inventory of UI Elements](#2-part-a--inventory-of-ui-elements)
3. [Part B — Principles of Excellent UI/UX Practice](#3-part-b--principles-of-excellent-uiux-practice)
4. [Part C — Choosing the Correct Widget](#4-part-c--choosing-the-correct-widget)
5. [Part D — Designing a Whole Screen as a Group](#5-part-d--designing-a-whole-screen-as-a-group)
6. [Part E — Consolidated Checklists](#6-part-e--consolidated-checklists)
7. [Part F — Design System Architecture](#7-part-f--design-system-architecture)
8. [Part G — Interaction and Behaviour Specification](#8-part-g--interaction-and-behaviour-specification)
9. [Part H — Responsive and Platform-Adaptive Design](#9-part-h--responsive-and-platform-adaptive-design)
10. [Part I — Complex Professional Desktop Applications](#10-part-i--complex-professional-desktop-applications)
11. [Part J — Data Visualisation and Information Design](#11-part-j--data-visualisation-and-information-design)
12. [Part K — Accessibility and Inclusive Design](#12-part-k--accessibility-and-inclusive-design)
13. [Part L — Internationalisation and Localisation](#13-part-l--internationalisation-and-localisation)
14. [Part M — Resilience, Performance, and Operational UX](#14-part-m--resilience-performance-and-operational-ux)
15. [Part N — AI Interface Design](#15-part-n--ai-interface-design)
16. [Part O — UX Quality Assurance and Governance](#16-part-o--ux-quality-assurance-and-governance)
17. [Part P — Anti-patterns and Common Design Failures](#17-part-p--anti-patterns-and-common-design-failures)
18. [Part Q — Complete Design Evaluation Framework](#18-part-q--complete-design-evaluation-framework)
19. [References and Further Reading](#19-references-and-further-reading)

---

## 1. Purpose and Scope

This document is a working reference for designing and delivering usable software interfaces. It covers:

- **What elements exist** — a canonical, platform-agnostic inventory of UI elements and when to use each.
- **How to practice well** — principles for clarity, consistency, feedback, accessibility, trust, and efficiency.
- **Which widget to pick** — a decision guide from task requirements to an appropriate control.
- **How to compose a screen** — rules for structuring task-oriented screens and workflows.
- **How interfaces behave** — interaction states, input methods, focus, validation, cancellation, and recovery.
- **How interfaces stay consistent** — design tokens, component contracts, patterns, and governance.
- **How to support complex software** — professional desktop workspaces, dense data, background operations, and multi-window workflows.
- **How to validate quality** — practical acceptance criteria, accessibility checks, usability tests, and operational measures.

It is intended for web, desktop, mobile, embedded, and kiosk interfaces, including conventional software and AI-enabled products. Native widget names differ by platform, but the underlying user needs and interaction principles are transferable. Platform conventions and technical constraints must still be respected.

---

## 2. Part A — Inventory of UI Elements

There is no finite “all UI elements” list because apps can invent custom widgets and composites. The following is a canonical inventory: use it as a checklist. “Used when” means the typical reason to include it.

### 2.1 Application chrome and containers

| Element | Used when |
|---|---|
| Window/frame | Top-level app surface needs a bounded workspace. |
| Dialog/modal | A focused task or decision must be completed or acknowledged before continuing. |
| Non-modal dialog | An auxiliary task can stay open alongside work. |
| Drawer/side panel | Secondary navigation, details, or contextual settings are needed. |
| Sidebar | Persistent navigation or context in multi-section apps. |
| Panel/pane | Related content must be grouped; master/detail or split workspaces. |
| Card | Related content/actions must be grouped; dashboards, feeds, galleries. |
| Tab container | Related views switch within the same context. |
| Accordion | Sections are optional or space is constrained; progressive disclosure. |
| Split pane | Resizable master/detail or comparison; two related areas needed at once. |
| Toolbar/ribbon | Frequent actions on command-heavy screens. |
| Status bar | Persistent state/system info (connection, sync, selection count). |
| Header/footer | App/site framing: identity, navigation, legal/help links. |
| Scroll area | Content exceeds viewport. |
| Popover container | Transient contextual content: details, filters, quick actions. |
| Carousel | Sequential media/content: galleries, onboarding, featured items. |
| Stepper container | Multi-step process: wizards, checkout, onboarding. |
| Sticky header/column | Key context (e.g., table headers, section titles) must remain visible during scrolling. |

### 2.2 Navigation elements

| Element | Used when |
|---|---|
| Menu bar | Desktop/command-rich apps need top-level commands. |
| Dropdown menu | Actions are grouped under a trigger. |
| Context menu | Actions apply to a specific item (right-click/long-press). |
| Tabs | Peer views are closely related. |
| Breadcrumbs | Deep hierarchies need location and upward navigation. |
| Sidebar navigation | Multi-page apps need persistent section switching. |
| Bottom navigation | Mobile top-level sections (3–5 primary destinations). |
| Pagination | Large sets must be paged (tables, search results). |
| Infinite scroll | Browsing exploratory, unbounded content (e.g., social feeds). Requires a way to reach footer/global nav. |
| Wizard stepper | Multi-step forms need progress shown. |
| Back/forward controls | History navigation in browsers/wizards. |
| Links/anchor links | Inline navigation to content or routes. |
| Skip link | Accessibility: bypass repeated navigation. |
| Tree navigation | Hierarchical navigation for folders/categories/org structures. |
| Command palette | Keyboard-first/power-user searchable command launcher. |
| Recent/favorites | Quick return to items in content-heavy apps. |
| Tab strip | Multiple open documents/views in editors/IDEs. |

### 2.3 Input controls

| Element | Used when |
|---|---|
| Text field | Short free-form text: names, titles, codes. |
| Text area | Longer free-form text: descriptions, comments. |
| Password field | Masked secret entry for credentials. |
| Search field | Query entry for search/filtering. |
| Number input | Numeric entry: quantities, prices. |
| Email/URL/tel inputs | Typed validation and appropriate keyboards. |
| Date/time picker | Date/time selection: scheduling, deadlines. |
| Calendar picker | Visual date selection: ranges, appointments. |
| Color picker | Color selection in design/settings. |
| File upload | Attach/import files: documents, images. |
| Drag-and-drop zone/handle | Reordering lists, uploading files, or arranging canvas elements. |
| Slider | Approximate value selection: volume, opacity, ranges. |
| Range slider | Min/max selection: filters, pricing. |
| Switch/toggle | Immediate binary setting: on/off preferences. |
| Checkbox | Independent binary/multi-select choice. |
| Radio button | Mutually exclusive choice from a small set. |
| Select/dropdown | Choose one from a known list. |
| Combobox/autocomplete | Typeahead selection from large/searchable lists. |
| Multi-select | Choose several options: tags, filters, permissions. |
| Chips/tags input | Enter multiple tokens: labels, recipients. |
| Rating | Score/quality input: reviews, feedback. |
| Signature pad | Capture signature: approvals, legal. |
| Rich text editor | Formatted content: documents, emails. |
| Code editor | Syntax-aware text: code, config. |
| Masked input | Formatted entry: phone, date, card numbers. |
| OTP input | One-time code for MFA. |
| CAPTCHA | Bot mitigation on public forms. |
| Hidden field | Non-visible data: IDs, state. |
| Form | Grouped inputs and submission for structured data entry. |
| Stepper input | Increment/decrement numeric value: quantities. |

### 2.4 Selection and picker controls

| Element | Used when |
|---|---|
| Checkbox group | Multiple independent choices: filters, settings. |
| Radio group | One-of-many choice: modes, plans. |
| Segmented control | Compact one-of-many switch: view modes. |
| Listbox | Selectable list: options, assignments. |
| Transfer list / dual listbox | Move items between sets: permissions, recipients. |
| Tree select | Hierarchical selection: categories, folders. |
| Cascading select | Dependent choices: country → state → city. |
| Emoji picker | Emoji selection in chat/social input. |
| Date range picker | Start/end selection: reports, bookings. |
| File picker | Choose files/folders for upload/import. |
| Color picker | Choose color in styling/settings. |

### 2.5 Action controls

| Element | Used when |
|---|---|
| Primary button | Main action; one per view/task. |
| Secondary button | Supporting action; alternatives. |
| Tertiary/text button | Low-emphasis action in dense UI. |
| Icon button | Compact action when the icon is clear. |
| Floating action button | Prominent primary action in mobile/content apps. |
| Split button | Primary action plus menu when variants exist. |
| Toggle button | On/off or mode action: formatting, view state. |
| Link button | Navigational action styled as link; inline actions. |
| Menu button | Opens an action menu for grouped commands. |
| Submit/reset | Form completion/clearing. |
| Close/cancel | Dismiss/abort in dialogs/forms. |
| Add/remove | Modify collections in lists/forms. |
| Duplicate | Copy an item in editors/managers. |
| Share | Distribute content in social/collaboration. |
| Download/upload | Transfer files for import/export. |
| Delete with confirmation | Destructive action when irreversible/high-impact. |

### 2.6 Data display elements

| Element | Used when |
|---|---|
| Table | Structured rows/columns for comparable records. |
| Data grid | Advanced table with sorting/filtering/editing for large datasets. |
| List | Simple ordered collection: items, feeds. |
| Tree | Hierarchical data: folders, categories. |
| Card | Summarized item in dashboards/galleries. |
| Badge | Small status/count: notifications, state. |
| Tag/chip | Label/category: filters, metadata. |
| Avatar | User/entity identity in profiles/comments. |
| Progress bar | Completion amount: uploads, tasks. |
| Operation/job centre | Inspect, pause, resume, cancel, retry, or review background operations. |
| Meter/gauge | Bounded value: usage, health. |
| Chart | Visual data trends for analytics. |
| Sparkline | Tiny trend in tables/cards. |
| Timeline | Chronological events: history, activity. |
| Calendar | Date-based data: schedules. |
| Map | Geographic data: locations, routes. |
| Kanban board | Status-based workflow: tasks, pipelines. |
| Pivot table | Aggregated analysis for reporting. |
| Key-value display | Properties/details in detail panels. |
| Statistic/KPI | Single metric in dashboards. |
| Tooltip/popover | Contextual detail for extra info. |
| Virtualized list | Large scrollable data for performance. |

### 2.7 Feedback and status elements

| Element | Used when |
|---|---|
| Alert/banner | Important message: warnings, errors, announcements. |
| Toast/snackbar | Transient confirmation after an action. |
| Snackbar | Transient message at screen bottom with a single related action (e.g., "Undo"). Distinct from passive Toast. |
| Pull-to-refresh | Users need to manually fetch latest data in a scrollable list (primarily mobile/touch). |
| Inline validation | Field-level error/help during form entry. |
| Progress indicator | Ongoing operation: loading, processing. |
| Operation status | Track queued, running, paused, cancelled, partially completed, and failed jobs. |
| Spinner | Indeterminate loading for short waits. |
| Skeleton | Placeholder while loading to reduce layout shift. |
| Empty state | No data; explain and offer next action. |
| Error state | Failed load/action; explain recovery. |
| Success state | Completed action confirmation. |
| Confirmation dialog | Verify risky action before delete/overwrite. |
| Notification center | Persistent alerts for async events. |
| Status badge | Compact state in lists/details. |
| Loading overlay | Block interaction during critical operations. |
| Offline indicator | Connection state in sync/network apps. |
| Unsaved-changes indicator | Dirty state in editors/forms. |
| Permission prompt | Request access: camera, location, notifications. |
| Cookie consent | Privacy choice on web. |
| Update prompt | New version available in installed/web apps. |

### 2.8 Overlays and transient surfaces

| Element | Used when |
|---|---|
| Modal dialog | Blocking task for critical decisions. |
| Non-modal dialog | Parallel task for auxiliary tools. |
| Popover | Anchored transient content: details, filters. |
| Tooltip | Hover/focus hint explaining icons. |
| Drawer | Slide-in panel for details/navigation. |
| Bottom sheet | Mobile transient panel for actions/details. |
| Lightbox | Media overlay for image/video viewing. |
| Context menu | Item-specific actions on right-click/long-press. |
| Hover card | Preview on hover for profiles/links. |
| Coach mark/tour | Onboarding hint for first-run guidance. |
| Backdrop/scrim | Focus/dimming behind modals/drawers. |

### 2.9 Search, filter, and sort

| Element | Used when |
|---|---|
| Search box | Query input for finding content. |
| Search results | Matched items after a query. |
| Autocomplete/suggestions | Query assistance for large vocabularies. |
| Filter controls | Narrow results in lists/tables. |
| Faceted filters | Multi-dimension filtering in catalogs/search. |
| Sort control | Order results in tables/lists. |
| Advanced search | Complex query builder for power users. |
| Saved search | Reusable query for repeated workflows. |
| Date range filter | Time-bounded results in reports/activity. |
| Filter chips | Show/remove active filters in complex filtering. |
| Clear/reset filters | Restore defaults after filtering. |

### 2.10 Data-grid-specific elements

| Element | Used when |
|---|---|
| Column header | Labels/sort trigger in tables. |
| Sort indicator | Shows order with sortable columns. |
| Row selection | Choose rows for bulk actions. |
| Bulk action bar | Actions on selected rows when multi-select exists. |
| Pagination | Page navigation for large datasets. |
| Column chooser | Show/hide columns in wide tables. |
| Inline edit | Edit cell directly for quick updates. |
| Expandable row | Reveal details for nested data. |
| Frozen columns | Keep key columns visible in wide tables. |
| Filter row | Per-column filtering in data grids. |
| Row actions | Item-specific commands in tables/lists. |
| Density control | Compact/comfortable rows for power users. |

### 2.11 Media and visual elements

| Element | Used when |
|---|---|
| Image | Visual content: media, illustration. |
| Image gallery | Collection of images for browsing media. |
| Video player | Video playback: tutorials, media. |
| Audio player | Audio playback: podcasts, voice. |
| Thumbnail | Preview image in lists/galleries. |
| Carousel | Rotating media for featured content. |
| Avatar | Identity image in social/collaboration. |
| Icon | Compact visual affordance in actions/navigation. |
| Illustration | Explanatory/empty-state art for onboarding/errors. |
| Map | Spatial content: locations, routes. |
| QR/barcode | Scannable code for sharing/identification. |
| Upload preview | Preview before upload for media/file input. |

### 2.12 Text and content elements

| Element | Used when |
|---|---|
| Heading | Hierarchy to structure pages. |
| Paragraph | Body text for content. |
| Label | Names a control in forms. |
| Helper text | Guidance near inputs. |
| Placeholder | Example/format hint in empty inputs. |
| Error text | Explains validation failure with invalid fields. |
| Caption | Secondary description under media/fields. |
| Blockquote | Quoted content in articles/comments. |
| Code block | Monospaced code for technical content. |
| Divider | Separates sections for grouping. |
| List | Bulleted/numbered content for scannable text. |
| Link | Navigational text for references/routes. |
| Callout | Emphasized note for tips/warnings. |
| Legal/consent text | Compliance in signup/checkout. |

### 2.13 Accessibility and system-level UI

| Element | Used when |
|---|---|
| Focus ring | Keyboard focus indicator for accessibility. |
| Skip link | Bypass navigation on pages with repeated nav. |
| Live region | Screen-reader announcements for dynamic status. |
| ARIA/semantic labels | Accessible names/roles on custom controls. |
| Keyboard shortcut help | Discover shortcuts in power-user apps. |
| Screen-reader-only text | Hidden accessible context for icon buttons. |
| High-contrast/reduced-motion settings | Accessibility preferences. |
| RTL (Right-to-Left) support | Designing for Arabic, Hebrew, or other RTL languages. |
| Language selector | Locale choice in internationalized apps. |
| Theme toggle | Light/dark/system preference. |
| Settings/preferences | App configuration for user/system options. |
| Profile menu | Account actions in authenticated apps. |
| Help/support | Assistance entry for documentation/contact. |
| Onboarding | First-run guidance to teach core flow. |
| Splash/loading screen | Startup state during initialization. |
| Login/auth | Identity gate when access control is needed. |
| Error boundary/crash report | Failure containment for unexpected errors. |
| License/activation | Entitlement check in commercial/installed software. |

### 2.14 Composite patterns (built from atomic elements)

| Pattern | Used when |
|---|---|
| Wizard | Multi-step task: setup, checkout. |
| CRUD form | Record management: create/read/update/delete. |
| Master-detail view | List plus selected item: inboxes, managers. |
| Dashboard | KPIs/charts/actions for monitoring. |
| Settings page | Grouped preferences for configuration. |
| Command palette | Searchable actions for keyboard-first apps. |
| Onboarding tour | Guided first use for complex products. |
| Empty/error/loading states | Lifecycle states for every data view. |
| Notification center | Async event inbox for collaboration/system events. |
| Data grid toolbar | Filters/sort/bulk actions for large datasets. |

**Key rule:** include an element only when it supports a user task, state, or accessibility need. Many “elements” are composites of simpler ones; treat “all elements” as this role-based checklist rather than a fixed widget list.

---

## 3. Part B — Principles of Excellent UI/UX Practice

Excellent UI/UX is not a single checklist; it is a set of principles applied together with research, testing, and iteration.

### 3.1 Start with users, tasks, and context
- Understand who the user is, what they are trying to accomplish, where they are, and what constraints they face.
- Design around real workflows and jobs-to-be-done, not internal org charts or feature lists.
- Practice: user research, task analysis, journey mapping, lightweight personas, continuous feedback.

### 3.2 Make the interface understandable at a glance
- Users should quickly see what the screen is for, what matters most, and what to do next.
- Use clear titles, labels, grouping, visual hierarchy, and plain language.
- Avoid jargon, ambiguous icons, and decorative complexity that competes with the task.

### 3.3 Match users’ mental models
- The system should behave the way users expect based on prior experience and the real-world domain.
- Use familiar patterns, conventional terminology, and predictable placement of controls.
- Deviate only when there is a clear benefit and the new pattern is easy to learn.

### 3.4 Be consistent
- Similar things should look and behave similarly; different things should look different.
- Consistency applies to layout, terminology, interaction patterns, icons, colors, spacing, and error handling.
- Consistency reduces learning cost and prevents false expectations.

### 3.5 Provide clear affordances and signifiers
- Users should be able to tell what is clickable, editable, draggable, selected, disabled, or destructive.
- Buttons should look like buttons; links should look like links; inputs should look editable.
- Use visual and textual cues, not color alone.

### 3.6 Give immediate, meaningful feedback
- Every action should produce a visible or audible response: loading, success, failure, validation, selection, progress.
- Show system status when users need to wait or when something changes.
- Feedback should be timely, specific, and proportional to the action.

### 3.7 Prevent errors before they happen
- Constrain inputs, use sensible defaults, confirm destructive actions, and make risky actions reversible where possible.
- Disable actions only when the reason is clear; otherwise explain why an action cannot proceed.
- Good error prevention is better than good error messages.

### 3.8 Make errors easy to recover from
- Error messages should say what happened, why, and what the user can do next.
- Preserve user input, offer undo, and avoid forcing users to restart a long flow.
- Place errors near the relevant field or action and use plain language.

### 3.9 Prefer recognition over recall
- Show options, recent items, examples, and context instead of requiring users to remember information.
- Use autocomplete, suggestions, previews, breadcrumbs, and visible state.
- Reduce memory burden, especially in complex or infrequent tasks.

### 3.10 Use progressive disclosure and simplicity
- Show the minimum needed for the current task; reveal advanced options when relevant.
- Simplify by removing nonessential choices, but do not hide information users need to decide.
- Complexity should be available on demand, not imposed upfront.

### 3.11 Design strong visual hierarchy
- Use size, weight, spacing, contrast, alignment, and color to show importance and relationships.
- Establish clear typography, spacing systems, grid alignment, and consistent component styling.
- Ensure contrast is sufficient and color is never the only signal.

### 3.12 Make it accessible, inclusive, and globalized
- Design for keyboard, screen readers, touch, motor impairments, low vision, color blindness, cognitive differences, and varied devices.
- Use semantic structure, accessible names, visible focus, readable text, adequate target sizes, captions, and reduced-motion support.
- For web content, use WCAG 2.2 Level AA as the default design and evaluation target unless a stricter legal, contractual, or product requirement applies. For native applications, apply the equivalent platform accessibility APIs and applicable standards.
- Design for internationalization (i18n) and localization (l10n): support text expansion without clipping, RTL layout mirroring, locale-sensitive dates/numbers, and pluralisation.
- Accessibility and localization are baseline quality requirements, not add-ons.

### 3.13 Support efficiency and flexibility
- Optimize common tasks for speed: sensible defaults, keyboard shortcuts, bulk actions, saved views, minimal steps.
- Allow experts to work faster without making beginners feel lost.
- Avoid unnecessary confirmation dialogs and repetitive data entry.

### 3.14 Design for trust, privacy, and ethics
- Be transparent about what data is collected, why, and how it is used.
- Do not use dark patterns, manipulative defaults, hidden costs, or confusing consent.
- Give users control over destructive actions, permissions, notifications, and subscriptions.

### 3.15 Make content part of the design
- Clear labels, instructions, empty states, errors, and onboarding copy are UI.
- Write in the user’s language, be concise, and state consequences before actions.
- Content should help users decide and act, not just describe the system.

### 3.16 Design responsive and performant experiences
- Layouts should adapt to screen size, input method, and context.
- Perceived performance matters: show useful feedback promptly, use skeletons where they stabilise layout, and use progress indicators for operations whose duration warrants them. Use optimistic UI only when the operation is safe to reconcile or reverse.
- Avoid layout shifts, indefinite blocking spinners, false progress percentages, and interactions that feel laggy.

### 3.17 Test with real users and measure outcomes
- Validate assumptions with usability testing, analytics, accessibility audits, and task-success metrics.
- Watch for confusion, errors, abandonment, and workarounds.
- Iterate: excellent UX is a process, not a one-time deliverable.

**Summary:** excellent UI/UX is **user-centered, clear, consistent, accessible, forgiving, efficient, trustworthy, and continuously tested**. The best interfaces make the right action obvious, the wrong action hard, and recovery easy.

---

## 4. Part C — Choosing the Correct Widget

A good widget choice is the control whose **semantics, cardinality, risk, frequency, and context** best match the user’s task. Use this as a decision aid, not a rigid law.

### 4.1 Core principle

**Choose the least powerful control that fully expresses the user’s choice or action and its constraints.**

A control should make clear:
- what can be entered or selected,
- how many things can be chosen,
- whether the choice is immediate or requires submission,
- what the consequence is,
- and how to recover from mistakes.

Prefer standard/platform-native controls unless a custom widget provides a clear usability gain.

### 4.2 Selection workflow

Before choosing a widget, answer:

1. **What is the user’s goal?** Enter data, choose an option, trigger an action, navigate, inspect data, or receive status?
2. **What is the data/action type?** Binary, one-of-many, multi-select, numeric, text, date/time, file, hierarchical, spatial, destructive action, etc.
3. **What is the cardinality?** 2–5 options, 6–20, or a large/searchable set?
4. **Are options known or unknown?** Static known list vs searchable/user-generated list.
5. **Is the consequence immediate or deferred?** Instant setting vs form submitted later.
6. **How risky/reversible is it?** Low-risk reversible vs destructive/irreversible.
7. **How frequent is the task?** Common tasks should be fast; infrequent tasks should emphasize recognition and guidance.
8. **What is the context?** Screen size, touch/mouse/keyboard, accessibility needs, platform conventions, performance.
9. **Can the user recover?** Undo, confirmation, inline validation, preserved input.

Then select the simplest standard control and test it with keyboard, touch, screen reader, and real users.

### 4.3 Requirement-to-widget guide

#### Data entry

| Requirement | Prefer | Notes / alternatives |
|---|---|---|
| Short single-line text | Text field | Use input type/validation for email, URL, phone. |
| Long free-form text | Text area | Rich text editor only if formatting is genuinely needed. |
| Secret entry | Password field | Provide show/hide and clear recovery path. |
| Search query | Search field | Add suggestions/autocomplete for large vocabularies. |
| Exact number | Number input / stepper | Use stepper for small bounded increments. |
| Approximate value | Slider | Use only when precision is not critical. |
| Date | Date picker | Allow typed entry where efficient. |
| Date range | Date range picker | Calendar for scheduling; typed range for reports. |
| File/image | File upload with preview | Show constraints: type, size, count. |
| Multiple tokens/tags | Chips input / combobox | Better than comma-separated text. |
| Code/config | Code editor | Use plain text area for simple values. |
| Structured form | Form with labels, helper text, inline errors | Do not rely on placeholders as labels. |

#### Selection

| Requirement | Prefer | Use instead when |
|---|---|---|
| Binary immediate setting | Switch/toggle | If it requires Save/submit, use checkbox. |
| Binary choice in a form | Checkbox | Use switch only for instant effect. |
| One choice from 2–4 visible options | Radio group or segmented control | Segmented control for compact mode/view switching. |
| One choice from 5–10 known options | Select/dropdown | Radio group if visibility matters and space allows. |
| One choice from large/searchable set | Combobox/autocomplete | Avoid giant dropdowns; use typeahead. |
| Multiple independent choices, small set | Checkbox group | Use multi-select when space is constrained. |
| Multiple choices from large set | Multi-select/combobox, transfer list | Transfer list for assigning/permissions. |
| Hierarchical choice | Tree select / cascading select | Tree for browsing; cascading for dependent categories. |
| Rating/score | Rating control | Use numeric input if precise score is needed. |
| Color | Color picker | Provide text/hex input for precision. |
| Reordering items | Drag-and-drop handle | Must provide a keyboard-accessible alternative (e.g., "Move up/down" buttons). |

#### Actions

| Requirement | Prefer | Notes |
|---|---|---|
| Main action | Primary button | One dominant primary action per focused task context. |
| Supporting action | Secondary button | Avoid competing primaries. |
| Low-emphasis action | Text/tertiary button or icon button | Icon-only needs accessible name and tooltip. |
| Destructive action | Danger button + confirmation or undo | Confirm only when impact is high/irreversible. |
| Grouped commands | Menu / split button | Split button when one action is primary and variants exist. |
| Bulk operation | Bulk action bar | Appears after multi-select. |
| Navigation | Link | Button for actions, link for navigation. |
| Form completion | Submit button | Label it specifically: “Create account,” not “Submit.” |

#### Navigation

| Requirement | Prefer | Notes |
|---|---|---|
| 3–5 top-level destinations | Bottom nav, tabs, or sidebar depending platform | Follow platform convention. |
| Deep hierarchy | Breadcrumbs + sidebar/tree | Breadcrumbs show location and upward path. |
| Multiple open documents/views | Tab strip | Tabs for peer views, not steps. |
| Searchable commands | Command palette | Good for keyboard-first/power-user apps. |
| Large result sets | Pagination | Infinite scroll only for exploratory feeds, not precise tasks. |
| Unbounded, exploratory content | Infinite scroll | Avoid if users need to reach a footer, bookmark a specific page, or compare discrete pages. |
| Multi-step process | Wizard/stepper | Show progress and allow back navigation. |

#### Data display

| Requirement | Prefer | Use instead when |
|---|---|---|
| Compare records across attributes | Table/data grid | Cards if visual/browse-oriented. |
| Browse visual items | Cards/gallery | Table if comparison is primary. |
| Simple ordered items | List | Table only when columns/attributes matter. |
| Hierarchy | Tree | Breadcrumbs for location, tree for browsing. |
| Trend/analytics | Chart | Table if exact values matter. |
| Single metric | Stat/KPI | Gauge/meter only for bounded values. |
| Chronological events | Timeline/activity list | Calendar for scheduled dates. |
| Spatial data | Map | List if geography is not essential. |
| Item details | Key-value panel | Tooltip/popover only for supplementary info. |

#### Feedback and status

| Requirement | Prefer | Notes |
|---|---|---|
| Field validation | Inline error/help text | Place near the field; preserve input. |
| Form-level problem | Alert/banner | Persistent and actionable. |
| Transient success/info | Toast | Passive, purely informational. Do not use for critical errors. |
| Transient message with action | Snackbar | Use for reversible actions (e.g., "Item deleted" + "Undo"). Do not stack multiple snackbars. |
| Persistent warning/error | Banner/alert | Must remain visible until resolved. |
| Blocking decision | Modal dialog | Only when user must decide before continuing. |
| Non-blocking detail | Popover/drawer | Drawer for more content; popover for transient. |
| Loading | Skeleton/spinner/progress | Skeleton for layout stability; progress for known duration. |
| No data | Empty state with next action | Explain why empty and what to do. |
| Offline/unsaved state | Status indicator/banner | Make state and recovery clear. |

#### Containers and overlays

| Requirement | Prefer | Avoid |
|---|---|---|
| Related peer views | Tabs | Tabs for steps if sequence matters. |
| Optional sections | Accordion | Hiding essential info. |
| Multi-step task | Wizard/stepper | Long single form when steps are distinct. |
| Master/detail | Split pane | Modal for routine detail viewing. |
| Secondary context | Drawer/side panel | Blocking modal for non-blocking context. |
| Blocking task/decision | Modal | Modal for information that can wait. |
| Transient contextual content | Popover | Popover for essential information. |
| Hover/focus hint | Tooltip | Tooltip for interactive content or essential info. |

### 4.4 Key “choose between” rules

- **Dropdown vs radio vs segmented control:** radio/segmented for few visible options; dropdown for many known options; combobox for searchable/large sets.
- **Checkbox vs switch:** checkbox for form choices submitted later; switch for immediate on/off settings.
- **Modal vs drawer vs popover:** modal for blocking decisions; drawer for secondary context; popover for transient supplementary detail.
- **Tabs vs accordion:** tabs for peer views; accordion for optional/progressive sections.
- **Table vs cards:** table for comparison across attributes; cards for browsing visual or heterogeneous items.
- **Search vs filter:** search for unknown items; filter for narrowing a known set; command palette for actions.
- **Pagination vs infinite scroll:** pagination for precise navigation/large datasets; infinite scroll for exploratory feeds.
- **Confirmation vs undo:** confirmation for irreversible/high-impact actions; undo for reversible low/medium-risk actions.
- **Slider vs number input:** slider for approximate/bounded values; number input for exact values.
- **Toast vs banner:** toast for transient success; banner for persistent, actionable status.
- **Toast vs Snackbar:** toast for passive, informational alerts; snackbar for transient alerts requiring a single, related action (like Undo).

### 4.5 Anti-patterns to avoid

- Dropdown for 2–3 options when radio buttons are clearer.
- Switch for a setting that requires Save.
- Modal for non-blocking information.
- Tooltip for essential instructions.
- Icon-only buttons without accessible names.
- Color-only status indicators.
- Table on narrow mobile screens without responsive treatment.
- Carousel for critical content.
- Confirmation dialog for every low-risk action.
- Custom widgets when native controls are sufficient.
- Placeholder text as the only label.
- Hiding advanced options without discoverability.
- Using drag-and-drop as the *only* way to reorder items (fails keyboard accessibility).
- Infinite scroll on pages where users need to reach the footer (e.g., for legal links or pagination).

### 4.6 Accessibility and platform checks

Every selected widget should satisfy:
- visible label and accessible name,
- keyboard operability and visible, unobscured focus,
- pointer/touch target size and spacing appropriate to the platform,
- sufficient contrast,
- correct screen-reader role, name, state, and value,
- not relying on color, position, or shape alone,
- zoom, reflow, and reduced-motion support,
- platform convention and responsive/adaptive behavior,
- an alternative to dragging where applicable,
- clear validation, cancellation, and recovery paths.

### 4.7 Final validation checklist

1. Does it match the data type and cardinality?
2. Does it make the choice/action obvious?
3. Is the consequence clear before acting?
4. Is it the simplest standard control that works?
5. Is it fast for frequent tasks and understandable for infrequent ones?
6. Can the user recover from mistakes?
7. Does it work with keyboard, touch, and screen reader?
8. Is it consistent with the rest of the interface and platform?
9. Have real users completed the task successfully with it?

---

## 5. Part D — Designing a Whole Screen as a Group

A screen/page is not a bag of widgets; it is a **single composition that moves a user from intent to outcome**. The rules below treat the screen as a group: purpose, structure, hierarchy, flow, states, and validation.

### 5.1 The governing principle

**One screen should have a clearly identifiable primary task or task context, with an obvious next step.**

Every element on the screen must help the user complete a task, understand the context, navigate a related workflow, or recover from a problem. Remove or relocate elements that serve none of these purposes. A focused task screen should avoid unrelated work. Complex professional applications may contain several coordinated work areas, provided that each area has a clear purpose, consistent navigation, and identifiable actions.

### 5.2 Define the screen before laying it out

Before choosing layout or widgets, write down:

1. **Purpose** — the single user goal this screen serves.
2. **Primary persona/context** — who arrives here, from where, on what device, in what state of mind.
3. **Entry points** — how users reach the screen; the first thing they need to see.
4. **Success criterion** — what observable outcome means the screen worked.
5. **Primary action** — the single most important control.
6. **Secondary actions** — supporting controls, clearly subordinate.
7. **Exit paths** — cancel, back, skip, save-and-leave, next step.
8. **Required data/states** — loading, empty, error, partial, offline, permission-denied.
9. **Constraints** — accessibility, performance, platform conventions, legal/consent needs.

If you cannot state the purpose and success criterion in one sentence each, the screen is not ready to design.

### 5.3 Structure the screen into zones

Divide the screen into meaningful regions and give each a clear role:

- **Identity/header zone** — where am I, what is this screen, key context.
- **Navigation zone** — how do I move within or away from this screen.
- **Primary content/work zone** — the task or data the screen exists for.
- **Action zone** — primary and secondary actions, placed where the task ends.
- **Feedback/status zone** — validation, alerts, progress, system state.
- **Supporting/contextual zone** — help, metadata, secondary details.

Rules:
- The primary work zone should dominate visually and spatially.
- Put actions **near the content they act on**, and the primary action near the natural end of the task.
- Keep feedback close to the thing it describes (field errors beside fields, form errors at the top, toasts for transient confirmation).
- Do not make the user hunt across the screen to connect an action to its object.
- **Responsive Zone Collapsing:** Zones must adapt predictably across breakpoints (e.g., Desktop sidebar navigation → Mobile bottom navigation or hamburger menu; multi-column forms → single-column on mobile).

### 5.4 Establish a clear visual hierarchy

Users should be able to answer in under a few seconds: **What is this? What matters most? What do I do next?**

- Establish a dominant focal point for the current task or work area — usually the task title, key metric, active document, or primary action.
- Use **size, weight, color, spacing, and position** consistently to rank importance; do not apply every emphasis technique to every element.
- The eye path should follow the task path: context → important information → relevant action.
- Limit competing focal points; several equally prominent elements flatten hierarchy.
- A focused form or workflow should have one clearly dominant primary action. A professional workspace may have separate primary actions for independent work areas, but they must not compete within the same task context.
- Secondary and tertiary actions must be visibly subordinate (style, placement, or grouping).
- Destructive actions must be visually distinct and never styled like a routine or primary action.

Rule of thumb: if you squint at the screen and cannot tell what it is for and what to click, the hierarchy has failed.

### 5.5 Group and separate by meaning

- **Proximity:** related items sit close together; unrelated items are separated by whitespace or dividers.
- **Similarity:** items with the same role share visual treatment.
- **Enclosure:** use cards/panels/fieldsets to group only when grouping is semantically real, not decorative.
- **Alignment:** align elements to a shared grid so the eye can scan vertically and horizontally.
- **Order:** arrange groups in the order the user thinks and acts, not the order of the database or org chart.
- **Label every group** if its meaning is not obvious; unlabeled groups become visual noise.

Rule: **whitespace is a grouping tool, not wasted space.** If everything is boxed, nothing is grouped.

### 5.6 Control density and cognitive load

- Match density to task and device: comparison-heavy desktop tables can be dense; mobile and infrequent tasks should breathe.
- Show the minimum needed to decide and act; move advanced options behind progressive disclosure.
- Prefer recognition over recall: show options, examples, defaults, recent items, previews.
- Limit choices per screen; if a screen needs many decisions, split into steps.
- Avoid duplicate information and decorative elements that compete with the task.
- Use plain, specific language: screen titles and button labels should state the outcome (“Create account,” “Send invoice”), not the mechanism (“Submit”).

### 5.7 Design the flow, not just the layout

A screen is a moment in a sequence. Design it as such:

- **Entry:** the first thing the user sees must confirm they are in the right place and what to do first.
- **Reading/tab order:** visual order, DOM order, and keyboard order should agree.
- **Task path:** the sequence of attention and action should be linear and obvious; avoid zig-zagging between distant controls.
- **Commit point:** place the primary action where the task naturally ends, and make its consequence clear.
- **Back/exit:** always provide a way out; preserve work on accidental exit.
- **Next step:** after success, tell or show the user what happens next (confirmation, redirect, summary, undo).
- **Re-entry:** if the user returns, restore context, draft, or progress where possible.

### 5.8 Design every state of the screen

A screen is not one picture; it is a set of states. Design and specify all of them:

- **Initial/loading** — skeleton or progress; avoid layout shift.
- **Empty** — explain why it is empty and offer the next action.
- **Partial data** — show what exists; never blank the screen for one missing field.
- **Error** — say what failed, why, and how to recover; preserve input.
- **Validation** — inline, specific, near the field; summary at top for long forms.
- **Success** — confirm the outcome and the next step.
- **Offline/degraded** — show state, what still works, and how pending changes will be handled.
- **Permission-denied/unauthorized** — explain and offer a path.
- **Background/pending** — show whether work continues after the user leaves the screen and how to inspect or cancel it.
- **Read-only/disabled** — explain unavailable actions where the reason is not self-evident.
- **RTL State** — ensure the layout mirrors correctly without breaking alignment or icon directionality (e.g., back arrows should point right in RTL).
- **Long content/overflow** — define scroll, truncation, and expansion behavior.
- **Responsive breakpoints** — define reflow, priority order, and what collapses or hides.

Rule: **a state without a designed message is a bug waiting to happen.**

### 5.9 Enforce consistency across screens

- Reuse layout patterns, components, spacing, typography, color roles, and terminology from the design system.
- Same action = same label, same position, same behavior everywhere.
- Same data type = same widget and formatting everywhere.
- Navigation, headers, and action placement should be predictable across screens so users learn once.
- Deviate only when the task genuinely differs, and document why.

Consistency is what lets users transfer learning from one screen to the next.

### 5.10 Make the screen accessible and operable

- Semantic structure: one page title, logical heading levels, landmarks/regions.
- Full keyboard operability with visible, unobscured focus and a logical tab order.
- Accessible names and appropriate roles/states/values for every control, including icon buttons.
- Sufficient contrast, readable text size, and targets that meet the applicable platform standard.
- Do not rely on color, position, or shape alone to convey meaning.
- Support zoom, reflow, reduced motion, and screen readers.
- Announce important errors, progress, and dynamic updates to assistive technology without excessive interruption.
- Manage focus correctly when dialogs open/close and when content changes.
- Provide a non-dragging alternative for drag operations.
- Test the screen with keyboard only, screen reader, zoom, and touch before shipping.

### 5.11 Make the screen fast and trustworthy

- Perceived performance: show something useful immediately; use skeletons, optimistic UI, progress for waits.
- Avoid blocking spinners for short operations; avoid layout shift.
- Be transparent about data use, costs, and consequences before commitment.
- No dark patterns: no hidden fees, pre-checked consent, confusing opt-outs, or guilt copy.
- Destructive or irreversible actions: confirm, require explicit intent, or offer undo.
- Sensible defaults that serve the user, not the business.

### 5.12 Validate the screen as a whole

Test the composition, not just components:

1. **Five-second test:** can a new user say what the screen is for and what to do?
2. **First-click test:** do users click the right starting point?
3. **Task-completion test:** can users finish the job without help?
4. **Error/recovery test:** can users recover from a mistake without restarting?
5. **State audit:** walk every state (loading, empty, error, success, offline, permission, RTL).
6. **Keyboard/screen-reader pass:** complete the task without a mouse and with a screen reader.
7. **Responsive pass:** smallest and largest supported viewports, touch and mouse.
8. **Consistency pass:** compare with sibling screens for labels, placement, patterns.
9. **Content pass:** titles, labels, helper text, errors, empty states are specific and human.
10. **Performance pass:** measure load, interaction latency, and layout stability.

### 5.13 Screen-level anti-patterns

- Multiple primary actions competing for attention.
- No clear screen title or purpose statement.
- Actions far from the content they affect.
- Critical content below the fold with no cue that it exists.
- Modal used for non-blocking information.
- Hiding essential information behind tooltips or hover.
- Dense walls of controls with no grouping or hierarchy.
- Placeholder text used as the only label.
- Custom layouts that break platform conventions without benefit.
- Undesigned empty, error, or loading states.
- Inconsistent labels/placement across sibling screens.
- Infinite scroll or carousel used for critical content.
- Confirmation dialogs for low-risk actions; no confirmation for destructive ones.
- Mobile screens that simply shrink a desktop table.

### 5.14 Screen patterns by purpose

| Screen purpose | Dominant zone | Primary action | Key rules |
|---|---|---|---|
| **Dashboard** | KPIs + trends | Drill into an area | Few metrics, clear grouping, no vanity charts |
| **List/index** | Table/list + filters | Open/create item | Search/filter/sort visible; bulk actions on selection |
| **Detail** | Key facts + actions | Edit or act | Summary first, then details; actions near object |
| **Form** | Fields + submit | Submit/save | One column, grouped fields, inline validation |
| **Wizard** | Step content + progress | Next/finish | Show progress, allow back, preserve state |
| **Search results** | Query + results | Open result | Show query, filters, result count, no dead ends |
| **Settings** | Grouped preferences | Save/apply | Group by mental model; immediate vs deferred clear |
| **Onboarding** | Value + first action | Start/complete | One idea per screen; skippable; progress visible |
| **Empty state** | Explanation + CTA | Create/import | Say why empty and what to do next |
| **Error page** | Cause + recovery | Retry/back | Plain language, preserve work, offer path |
| **Checkout/commit** | Summary + total | Confirm/pay | Show costs and consequences before commit |

---

## 6. Part E — Consolidated Checklists

### 6.1 Widget selection checklist

1. Does it match the data type and cardinality?
2. Does it make the choice/action obvious?
3. Is the consequence clear before acting?
4. Is it the simplest standard control that works?
5. Is it fast for frequent tasks and understandable for infrequent ones?
6. Can the user recover from mistakes?
7. Does it work with keyboard, touch, and screen reader?
8. If it involves drag-and-drop, is there a keyboard-accessible alternative?
9. Is it consistent with the rest of the interface and platform?
10. Have real users completed the task successfully with it?

### 6.2 Screen design checklist

1. Each screen or work area has a clearly stated purpose and an unambiguous primary action for its task context.
2. The first thing seen confirms location and next step.
3. Visual hierarchy makes the task and action obvious at a glance.
4. Elements are grouped by meaning and aligned to a grid.
5. The flow from entry to commit to next step is linear and obvious.
6. All states are designed: loading, empty, error, success, offline, permission, RTL.
7. Labels, errors, empty states, and confirmations are specific and human.
8. The screen is consistent with sibling screens and the design system.
9. It is fully operable by keyboard, touch, and screen reader.
10. It is fast, stable, and free of dark patterns.
11. Does the layout gracefully handle text expansion (e.g., translated strings) without breaking or truncating?
12. Are sticky elements (headers, action bars) used judiciously and do they avoid obscuring content?
13. It has been tested with real users against the success criterion.

### 6.3 Accessibility checklist (applies to every element and screen)

- Visible label and accessible name for every control.
- Keyboard operability with visible focus and sensible tab order.
- Adequate pointer/touch target size and spacing for the platform.
- Sufficient contrast; do not rely on color alone.
- Screen-reader role, name, state, and value exposed.
- Zoom, reflow, and reduced-motion support.
- Error messages and important dynamic updates announced.
- Focus is visible and not obscured by sticky or overlay content.
- Platform conventions and responsive behavior respected.
- RTL layout mirroring is functional and logical.
- Dragging has a single-pointer alternative; keyboard alternatives are also provided where appropriate.
- Dialogs and popovers have predictable focus entry, containment where needed, dismissal, and focus restoration.


## 7. Part F — Design System Architecture

A design system is the shared language and implementation contract that keeps an application coherent as screens, teams, and features grow. It includes more than a component library: it includes foundations, tokens, components, patterns, documentation, governance, and validation.

### 7.1 Design-system layers

Organise the system into explicit layers:

1. **Foundations** — color, typography, spacing, layout grids, elevation, borders, motion, iconography, and breakpoints.
2. **Design tokens** — named, reusable values that express design intent.
3. **Primitives** — low-level controls and structural components such as buttons, fields, labels, and separators.
4. **Composite components** — tables, toolbars, navigation groups, dialogs, filters, and other combinations.
5. **Patterns** — repeatable solutions to workflows such as search, editing, import, review, and confirmation.
6. **Templates** — reusable screen-level arrangements for common page or workspace types.
7. **Guidance and governance** — usage rules, accessibility rules, ownership, change control, and testing.

Do not confuse a component library with a complete design system. A library provides code; the system also explains when and how that code should be used.

### 7.2 Design tokens

Use named tokens rather than scattering raw values throughout the interface.

Recommended token groups:

| Token group | Examples | Rules |
|---|---|---|
| Color | `surface`, `text-primary`, `border-subtle`, `action-primary`, `status-error` | Use semantic roles, not names tied only to a particular screen. |
| Typography | font family, size, weight, line height, letter spacing | Define a readable scale and support text scaling. |
| Spacing | `space-1` through `space-n` | Use a consistent spacing scale; avoid arbitrary one-off gaps. |
| Sizing | control heights, icon sizes, touch targets, panel widths | Distinguish comfortable and compact density where useful. |
| Shape | corner radius, border width, divider style | Keep shape consistent with component role. |
| Elevation | shadow, overlay level, stacking layer | Define a predictable layering model. |
| Motion | duration, easing, reduced-motion alternative | Motion must communicate state or relationships. |
| Layout | content width, grid, breakpoints, pane minima | Adapt to content and platform constraints. |
| Iconography | icon family, size, stroke/fill conventions | Keep meaning consistent and provide accessible names. |

Prefer three token levels where scale warrants it:

- **Primitive tokens:** raw palette or scale values.
- **Semantic tokens:** roles such as `text-primary`, `surface-raised`, or `status-warning`.
- **Component tokens:** narrowly scoped adjustments for a component when semantic tokens cannot express the requirement.

Avoid creating a token for every isolated pixel difference. Tokenisation should improve consistency and make change safer, not create unnecessary indirection.

### 7.3 Semantic color and theme rules

- Use semantic color roles for text, surfaces, borders, actions, focus, selection, and status.
- Do not use the same color to mean unrelated things in different parts of the application without a clear contextual distinction.
- Define light, dark, and high-contrast behavior where supported.
- Verify contrast for every state, including hover, focus, disabled, selected, and error states.
- Never communicate status through color alone; pair color with text, iconography, shape, or another clear signal.
- Do not use a disabled-looking style for information that remains interactive.

### 7.4 Component contract

Every reusable component must have a documented contract containing:

1. Name and purpose.
2. User task it supports.
3. Anatomy and content slots.
4. Variants and configuration options.
5. Supported states and transitions.
6. Input and output behavior/events.
7. Keyboard, pointer, touch, and assistive-technology behavior.
8. Responsive and density behavior.
9. Validation and error behavior.
10. Usage guidance and anti-patterns.
11. Implementation and test coverage.
12. Version, owner, and deprecation status.

Components should expose meaningful semantics rather than only visual styling. A button component must behave like a button; a tab must expose and implement tab behavior; a menu must support its intended navigation and keyboard model.

### 7.5 Component variants and composition

- Provide variants only when they represent meaningful differences in role, importance, density, or behavior.
- Avoid arbitrary configuration combinations that produce undefined or contradictory states.
- Prefer composition over large components with many unrelated flags.
- Keep component APIs small, typed, predictable, and documented.
- Ensure composed components preserve focus order, semantics, validation, and responsive behavior.
- Do not nest interactive controls in ways that create conflicting activation or focus behavior.

### 7.6 Consistency and exceptions

- Same meaning should have the same label, visual role, and behavior throughout the product.
- Same action should use consistent placement and shortcut behavior wherever practical.
- Same data type should use consistent formatting and interaction.
- Record intentional deviations and explain why the workflow requires them.
- Do not force identical layouts on screens with genuinely different tasks or platforms.

### 7.7 Design-system governance

Define ownership and change control:

- Name an owner or responsible team for shared tokens and components.
- Document supported versions and compatibility expectations.
- Use semantic versioning or an equivalent explicit compatibility policy.
- Mark components as experimental, stable, deprecated, or removed.
- Provide migration guidance for breaking changes.
- Review accessibility and regression impact before changing shared components.
- Maintain a searchable catalogue with live examples and usage guidance.
- Collect feedback from product teams and users of the system.

### 7.8 Design-system acceptance checklist

- Tokens represent semantic intent and are centrally managed.
- Components have documented variants, states, and interaction contracts.
- Components are keyboard and assistive-technology operable.
- Visual and behavioral consistency is tested across screens.
- Themes and density modes have been reviewed.
- Responsive and localisation behavior is documented.
- Changes have owners, version information, and migration guidance.
- Exceptions are documented rather than silently copied.

---

## 8. Part G — Interaction and Behaviour Specification

A visual design is incomplete until the behavior of every interactive element is defined. The interface must communicate not only what an element looks like, but also what happens when the user interacts with it, what state follows, and how the user can recover.

### 8.1 Define a state model
Choose states appropriate to each component. Not every component needs every state.

| State | Meaning | Required behavior |
|---|---|---|
| Idle/default | Available and not currently engaged | Show the normal affordance. |
| Hover | Pointer is over the target | Use a restrained cue; do not make hover the only way to discover important content. |
| Focused | Target has keyboard or programmatic focus | Show a visible focus indicator. |
| Pressed/active | Activation is in progress | Provide immediate feedback and avoid duplicate activation. |
| Selected | User has chosen the item | Make selection persistent and distinguish it from focus. |
| Expanded/collapsed | Content is revealed or hidden | Expose state and allow predictable toggling. |
| Disabled | Action is unavailable | Prevent activation; explain the reason when not obvious. |
| Read-only | Value is visible but not editable | Preserve readability and communicate non-editability. |
| Loading/pending | Work has started but is incomplete | Show progress or a clear pending state; prevent unsafe duplicate actions. |
| Success | Operation completed | Confirm the result and next step when needed. |
| Invalid/error | Input or operation failed | Explain the problem and provide a recovery path. |
| Empty | No value or results exist | Explain the state and offer an appropriate next action. |

Do not conflate focus, hover, selection, and activation. For example, a focused row in a data grid is not necessarily selected, and a selected tab is not necessarily the tab currently under the pointer.

### 8.2 Specify input modality behavior

For each interactive component, define applicable behavior for:

- Mouse and other pointer devices.
- Keyboard, including Tab, Shift+Tab, Enter, Space, Escape, and arrow keys where appropriate.
- Touch and gesture input.
- Pen or stylus where supported.
- Assistive technology, including screen readers and switch access.

Do not assume that a touch gesture is available on desktop or that hover exists on touch devices. Provide equivalent ways to complete important tasks across supported input modes.

### 8.3 Focus and selection rules

- Focus must always be visible when keyboard interaction is supported.
- Focus order should follow the logical task order.
- Do not move focus unexpectedly after routine updates.
- When a modal dialog opens, move focus into it according to its purpose and keep keyboard interaction within it while it is modal.
- When a dialog closes, return focus to the invoking control or a logical successor if that control no longer exists.
- When navigation changes the main content, provide a predictable focus destination and announce the change when necessary.
- Distinguish the focused item from selected items in lists, trees, and grids.
- Do not remove focus styling merely because a pointer was used if keyboard focus remains active.

### 8.4 Activation, cancellation, and repeated input

- Define whether activation occurs on press, release, or completed gesture according to platform conventions.
- Prevent accidental double submission of operations that must execute once.
- Use debouncing or throttling only when it improves task behavior; never make controls feel unresponsive.
- Ensure Escape or an explicit cancel action has predictable behavior where cancellation is supported.
- Distinguish cancelling an operation from merely closing the window that displays it.
- Confirm before irreversible actions; prefer undo for reversible low- or medium-risk actions.
- Preserve entered data when an operation fails or is cancelled, unless retention would create a security or privacy risk.

### 8.5 Forms and validation behavior

- Validate at a useful time: on blur, during entry, or on submission depending on the field and the cost of an error.
- Avoid announcing an error before a user has had a reasonable opportunity to provide input.
- Explain what is wrong and how to correct it, not just that a value is invalid.
- Associate error text with the relevant control programmatically.
- Preserve valid values when other fields fail validation.
- For long forms, provide a summary that links to invalid fields as well as local messages.
- Do not rely on color or icon alone to identify invalid data.
- Distinguish validation errors from system or network errors.

### 8.6 Menus, tabs, trees, and data grids

- Use established interaction patterns for composite widgets; do not improvise keyboard behavior.
- Define whether arrow keys move focus, change selection, or expand/collapse nodes.
- Define Home, End, Page Up, Page Down, Enter, Space, and Escape behavior where applicable.
- Ensure keyboard users can reach actions that are available through pointer interaction.
- In a data grid, document cell navigation, row selection, editing, commit, cancel, and movement between the grid and surrounding controls.
- In a tree, define expansion, collapse, selection, and parent/child navigation.
- In tabs, define the relationship between focus movement and activation.
- Use the WAI-ARIA Authoring Practices Guide for web widget patterns, adapting only when there is a justified platform-specific reason.

### 8.7 Tooltips, popovers, and contextual help

- Tooltips should be brief, supplementary, and available by keyboard focus as well as pointer hover.
- Do not put essential instructions, required content, or critical actions only in a tooltip.
- Interactive content should not be implemented as a simple tooltip.
- Popovers must have predictable opening, dismissal, focus, and positioning behavior.
- Prevent popovers from being clipped or obscured by their parent container or viewport edge.
- On touch devices, provide an explicit trigger and dismissal method.

### 8.8 Motion and feedback

- Motion should explain a state change, spatial relationship, or system response.
- Keep transitions short and purposeful; avoid animation that delays a user's task.
- Respect reduced-motion preferences and provide a non-motion equivalent where needed.
- Avoid flashing or rapidly moving content that creates accessibility or safety risks.
- Do not animate every hover or state change merely for decoration.
- Ensure motion does not obscure content or move controls away from the user's expected location.

### 8.9 Interaction specification template

For each non-trivial interactive component or workflow, document:

| Field | What to specify |
|---|---|
| Purpose | User task and intended outcome. |
| Entry condition | How the user reaches the component or workflow. |
| States | Default, focus, selected, disabled, loading, error, and other relevant states. |
| Input | Mouse, keyboard, touch, assistive technology. |
| Activation | What triggers the action and when. |
| Feedback | Immediate and final response. |
| Validation | Rules, timing, and error placement. |
| Cancellation | Whether and how the operation can be cancelled. |
| Recovery | Undo, retry, edit, or restore behavior. |
| Accessibility | Name, role, state, value, announcements, focus. |
| Acceptance tests | Observable criteria that prove correct behavior. |

---

## 9. Part H — Responsive and Platform-Adaptive Design

Responsive design is not simply shrinking a desktop screen. The content, interaction model, navigation, and information priority must adapt to the available space and input method.

### 9.1 Design from content and constraints

- Choose breakpoints where the content or workflow stops working well, not only where a device category changes.
- Define supported minimum and maximum viewport sizes.
- Allow flexible resizing where desktop users are expected to resize windows.
- Design layouts that tolerate variable text length, font scaling, and user-selected display density.
- Avoid fixed widths and heights unless the task or platform requires them.
- Define what reflows, moves, collapses, becomes scrollable, or is removed at each breakpoint.

### 9.2 Preserve information priority

When space is limited:

1. Keep the primary task and its required context visible.
2. Preserve critical status, errors, and consequences.
3. Move secondary details into an accessible panel or progressive disclosure pattern.
4. Avoid hiding actions that are necessary to complete the task.
5. Make the existence of collapsed content discoverable.

Do not solve a narrow layout by merely shrinking text or controls until they are unusable.

### 9.3 Adapt to input methods

- Use touch-appropriate target sizing and spacing on touch-first devices.
- Do not require hover to access essential commands.
- Provide keyboard access for pointer-driven functionality.
- Avoid hover-only menus and tiny drag handles as the only interaction method.
- Support common platform gestures only when they are discoverable and do not conflict with system gestures.
- Provide visible alternatives for gestures that are not obvious.

### 9.4 Navigation adaptation

- Desktop sidebars may become drawers, compact navigation, or bottom navigation on narrow screens.
- Preserve labels and hierarchy when navigation changes form.
- Make the active location clear after navigation is collapsed.
- Do not hide global search, critical status, or account/security controls without providing a discoverable alternative.
- Keep browser navigation and application navigation behavior predictable.

### 9.5 Responsive data presentation

- Do not simply compress a wide data grid into a narrow viewport.
- Prioritise key columns and provide a clear way to inspect secondary attributes.
- Use horizontal scrolling only when users can understand that additional columns exist and can keep row context while scrolling.
- Consider responsive cards or detail views when record comparison is not the primary task.
- Keep sort, filter, selection, and bulk-action behavior usable at every supported size.

### 9.6 Platform adaptation

Respect the conventions of the platform rather than forcing identical implementations everywhere.

- Web: browser navigation, semantic HTML, link behavior, responsive reflow, and web accessibility requirements.
- Desktop: window management, keyboard shortcuts, menus, dense information, resizable panes, and persistent workspaces.
- Mobile: touch ergonomics, platform navigation, safe areas, lifecycle interruptions, and constrained attention.
- Embedded/kiosk: limited input methods, visibility at distance, predictable recovery, and restricted navigation.

Consistency means consistent meaning and behavior, not identical pixel placement on every platform.

### 9.7 Responsive acceptance checklist

- Content remains readable at supported widths and zoom levels.
- Primary tasks remain possible without hidden or inaccessible controls.
- Navigation adapts without losing orientation.
- Tables and complex content have an intentional narrow-screen strategy.
- Touch and keyboard alternatives are available.
- Text expansion and dynamic content do not cause clipping or overlap.
- Focus order matches the reflowed visual order.
- Portrait, landscape, and window-resize cases are tested where relevant.

---

## 10. Part I — Complex Professional Desktop Applications

Professional desktop software often supports sustained work, dense information, multiple documents, custom workspaces, and expert workflows. Its design should not be forced into the conventions of a simple mobile or single-page application.

### 10.1 Workspace architecture

Support the structures required by the product:

- Main window with clearly separated work areas.
- Dockable, pinnable, collapsible, or floating panels where useful.
- Resizable split panes with visible, usable splitter handles.
- Tabbed documents or views when users work on multiple items.
- Master-detail layouts for selecting and inspecting records.
- Optional multi-window workflows for independent tasks or multiple monitors.
- Contextual toolbars whose commands correspond to the active selection or work area.

Do not introduce docking, tabs, or multiple windows simply because the toolkit supports them. Each structure must solve a real workflow problem.

### 10.2 Workspace persistence

- Save user-selected panel visibility, sizes, positions, tabs, and layout when persistence is useful.
- Provide a reliable reset or restore-default-workspace command.
- Detect invalid or obsolete saved layouts and recover to a usable default.
- Avoid restoring windows off-screen after monitor removal or resolution changes.
- Respect privacy and shared-device constraints when persisting recent documents or workspace context.
- Make it clear whether layout state is local, synchronised, or account-specific.

### 10.3 Dense information and progressive disclosure

- Allow compact and comfortable density modes where workflows justify them.
- Keep data alignment, column headers, units, and selection state clear.
- Provide configurable columns and saved views for users who repeatedly inspect large datasets.
- Use tooltips for supplementary definitions, not as the only source of critical values.
- Keep common commands visible and move infrequent commands into menus or command search.
- Avoid decorative whitespace that wastes space in expert workflows, but preserve enough spacing for scanning and error prevention.

### 10.4 Keyboard-first and expert workflows

- Provide a searchable command palette when the command set is large.
- Define consistent shortcuts and show them beside commands where useful.
- Avoid shortcut conflicts with the operating system, assistive technology, and common text-editing behavior.
- Allow users to discover, customise, and reset shortcuts when customisation is supported.
- Provide menu and pointer access as alternatives to shortcuts.
- Ensure focus remains in the intended editor, panel, or document after commands run.
- Support bulk operations and multi-selection when they materially improve repeated work.

### 10.5 Multi-document and tab behavior

Specify:

- How documents are opened, duplicated, pinned, reordered, and closed.
- How unsaved changes are indicated and protected.
- What happens when the user closes a dirty tab or exits the application.
- Whether closing a tab returns focus to the adjacent, previously active, or most relevant tab.
- How long titles are truncated and how full names are revealed.
- How duplicate documents or the same resource opened in multiple tabs are distinguished.
- How tab overflow and tab navigation work by keyboard.

### 10.6 Drag-and-drop and cross-panel operations

- Show valid drop targets and the expected result before committing a drop.
- Distinguish move, copy, link, import, and reorder operations.
- Provide a non-dragging single-pointer alternative for every dragging action that is not essential.
- Provide keyboard alternatives where appropriate.
- Prevent accidental destructive drops and clarify cross-volume or cross-context behavior.
- Show progress and recovery for long-running transfers.

### 10.7 Multi-monitor and window behavior

- Respect operating-system window management conventions.
- Handle DPI scaling and mixed-resolution monitors.
- Restore windows within the currently available display area.
- Avoid modal dialogs appearing behind their parent window.
- Define how child windows behave when the parent is minimised, moved, or closed.
- Test window restoration after monitor docking/undocking and remote desktop changes where relevant.

### 10.8 Desktop application acceptance checklist

- Major work areas have clear purpose and independent context.
- Panels and splitters behave predictably and remain operable by keyboard where applicable.
- Workspace restoration cannot strand users with inaccessible panels.
- Multi-document and unsaved-change behavior is explicit.
- Common commands are discoverable and expert shortcuts are consistent.
- Dense tables remain readable and configurable.
- Drag-and-drop has accessible alternatives and safe feedback.
- Mixed DPI, multiple monitors, and window resizing are tested.

---

## 11. Part J — Data Visualisation and Information Design

Data visualisation should help users understand a pattern, compare values, identify exceptions, or make a decision. A chart is not automatically better than a table, and visual polish must not compromise numerical accuracy.

### 11.1 Start with the analytical task

Identify whether the user needs to:

- Compare categories or records.
- Understand change over time.
- See distribution or variation.
- Understand part-to-whole relationships.
- Identify correlation or outliers.
- Inspect geographic relationships.
- Monitor a bounded operational value.
- Read exact values or export the underlying data.

Choose the display that best supports the question, not the most visually impressive chart.

### 11.2 Chart selection guidance

| Analytical task | Commonly suitable display | Cautions |
|---|---|---|
| Compare categories | Bar/column chart | Start numeric axes at meaningful values; avoid excessive categories. |
| Trend over time | Line chart | Use an appropriate time scale and show gaps in data honestly. |
| Distribution | Histogram, box plot, density plot | Explain bins, quartiles, and outliers where needed. |
| Part-to-whole | Stacked bar; limited-use pie/donut | Do not use pie/donut for many categories or close comparisons. |
| Relationship | Scatter plot | Clarify axes, units, and whether correlation is being implied. |
| Geographic pattern | Map | Do not use a map when geography adds no decision value. |
| Bounded operational value | Meter/gauge or KPI | Show the scale, threshold, and exact value. |
| Exact comparison | Table | Prefer exact values when small differences matter. |

### 11.3 Accuracy and integrity

- Label axes, units, time periods, and aggregation methods.
- Use honest scales and make truncated axes explicit where appropriate.
- Avoid 3D effects that distort comparisons.
- Do not imply causation from correlation.
- Explain missing, estimated, delayed, or sampled data.
- Distinguish zero from missing or unavailable values.
- Make filters and aggregation state visible.
- Include the relevant date range and data freshness.
- Preserve sufficient precision for the task; do not imply false precision.

### 11.4 Accessible visualisation

- Do not rely on color alone to distinguish series or states.
- Use adequate contrast, patterns, labels, shapes, or line styles where needed.
- Provide a text summary and/or accessible data table for important charts.
- Ensure keyboard users can inspect relevant data points when the chart is interactive.
- Provide accessible names and descriptions that communicate the chart's purpose and key result.
- Do not make hover the only way to discover a value.
- Use clear legends and avoid visually indistinguishable series.

### 11.5 Interactive charts and dashboards

- Make drill-down, filtering, highlighting, and selection behavior discoverable.
- Show active filters and provide a clear way to remove or reset them.
- Preserve context when moving from summary to detail.
- Ensure chart selections and table selections stay synchronised when they represent the same data.
- Avoid excessive animation and respect reduced-motion preferences.
- Do not let a dashboard become a wall of unrelated charts; group by decisions or operational questions.

### 11.6 Tables and large datasets

- Use tables when exact values and row-to-row comparison matter.
- Label columns clearly and include units in headers or values.
- Support sorting only where the sort meaning is unambiguous.
- Make filtering, pagination, virtualisation, and result counts understandable.
- Keep row selection distinct from keyboard focus.
- Provide clear selected-row counts and contextual bulk actions.
- Preserve column and row context during horizontal or vertical navigation.
- Make empty, loading, partial, and error states explicit.
- Provide export when it supports a real downstream workflow, and communicate export scope and format.

### 11.7 Data-visualisation acceptance checklist

- The visual form matches the analytical task.
- Units, ranges, time periods, and aggregations are clear.
- Missing or stale data is represented honestly.
- Color is not the only signal.
- Important charts have accessible text or tabular alternatives.
- Interactive values are keyboard accessible.
- Filters, drill-down, and selection preserve user context.
- Exact-value workflows have a suitable table or export path.

---

## 12. Part K — Accessibility and Inclusive Design

Accessibility is a core quality requirement. It must be considered during requirements, design, implementation, content creation, testing, and release. A control that looks accessible but cannot be used with the supported input methods is not accessible.

### 12.1 Standards and conformance targets

- For web content, use **WCAG 2.2 Level AA** as the default design and evaluation target unless applicable law, contract, procurement requirements, or product policy requires a stricter target.
- Treat WCAG as a set of testable success criteria, not as a visual style guide.
- For desktop and mobile applications, use the platform accessibility APIs and applicable native standards in addition to relevant WCAG principles.
- Where products are subject to European accessibility requirements, evaluate the applicable legal and harmonised standards, including the relevant edition of EN 301 549. Do not assume that a general WCAG statement alone establishes legal compliance.
- The W3C WCAG 3.0 work is a developing draft, not a replacement conformance target for WCAG 2.2. Monitor its progress but do not claim conformance to a draft as if it were a final standard.

### 12.2 Keyboard and focus accessibility

- All functionality must be operable by keyboard unless the underlying task inherently requires a different input method.
- Provide a visible focus indicator that is not obscured by sticky headers, panels, dialogs, or overlays.
- Maintain a logical focus order and avoid keyboard traps.
- Provide a way to bypass repeated navigation in web interfaces.
- Ensure custom widgets implement an appropriate keyboard interaction model.
- Preserve focus after actions and restore it after transient surfaces close.
- Do not make focus state indistinguishable from hover or selection.

### 12.3 Pointer and touch accessibility

- For web content conforming to WCAG 2.2 AA, satisfy Target Size (Minimum): generally 24 × 24 CSS pixels, subject to the criterion's spacing and other exceptions.
- Aim for approximately 44 × 44 CSS pixels or the applicable native-platform recommendation for frequently used touch controls where practical. This is a usability target, not a replacement for the exact WCAG criterion.
- Provide adequate spacing between adjacent targets.
- Do not require dragging as the only way to complete an action. Provide a single-pointer alternative that does not require dragging, subject to applicable exceptions.
- Provide keyboard alternatives as well where appropriate.
- Do not rely on hover for essential information or actions.

### 12.4 Semantics and assistive technology

- Use native semantic elements and controls where possible.
- Provide accessible names, roles, states, values, and relationships.
- Associate labels, descriptions, instructions, and validation messages programmatically with controls.
- Announce important status changes and errors through appropriate live-region or platform announcement mechanisms.
- Avoid excessive or repetitive announcements.
- Ensure custom controls expose the same meaningful state that sighted users can perceive visually.
- For web applications, consult the WAI-ARIA Authoring Practices Guide before implementing custom composite widgets.

### 12.5 Visual and cognitive accessibility

- Maintain sufficient text and non-text contrast.
- Support text resizing and reflow without loss of content or functionality.
- Avoid conveying meaning only through color, shape, position, sound, or animation.
- Use plain language, consistent terminology, and predictable layouts.
- Break complex tasks into understandable steps without unnecessarily fragmenting simple workflows.
- Provide clear instructions and error recovery.
- Avoid time limits where possible; when they are necessary, provide appropriate warnings and extensions subject to security and task constraints.
- Avoid unnecessary memory tests, complex authentication puzzles, or repeated entry of information.

### 12.6 Media, motion, and sensory access

- Provide captions for prerecorded video with meaningful speech and relevant audio information.
- Provide transcripts for audio content where appropriate.
- Provide audio description or equivalent access to important visual information when required by the task and applicable standard.
- Respect reduced-motion settings.
- Avoid flashing content that may trigger seizures or discomfort.
- Do not use sound as the sole notification channel.

### 12.7 Inclusive research and testing

- Include people with varied abilities, devices, ages, and experience levels in research where feasible.
- Test with keyboard-only navigation, screen readers, magnification/zoom, high contrast, and touch.
- Test real workflows, not isolated controls only.
- Use automated tools to detect some issues, but do not treat automated scans as proof of accessibility.
- Record known barriers, severity, affected workflows, and remediation plans.

### 12.8 Accessibility acceptance checklist

- Applicable standards and target conformance level are identified.
- All essential functionality works by keyboard.
- Focus is visible, logical, and not obscured.
- Controls have correct accessible names and semantics.
- Pointer and touch targets meet applicable requirements.
- Dragging has an appropriate single-pointer alternative.
- Contrast, zoom, reflow, captions, and reduced motion are addressed.
- Dynamic status and errors are announced appropriately.
- Manual assistive-technology testing has been completed for critical workflows.
- Remaining barriers are documented with owners and remediation plans.

---

## 13. Part L — Internationalisation and Localisation

Internationalisation (i18n) is the design and engineering work that makes localisation possible. Localisation (l10n) adapts the product to a language, region, writing system, or cultural context. Both must be considered before layouts and data models become difficult to change.

### 13.1 Text and layout expansion

- Do not hard-code widths based on one language's labels.
- Use flexible layouts that accommodate longer and shorter translations.
- Treat 30% text expansion as a planning heuristic only; actual expansion varies by language, content, and font.
- Support user text scaling and system font settings.
- Avoid truncating critical instructions, errors, prices, dates, and action labels.
- Provide wrapping or alternative layouts when text does not fit.
- Test with pseudolocalised strings and long translated content before final translation is complete.

### 13.2 Locale-sensitive data

- Format dates, times, numbers, currencies, and measurements using the selected locale.
- Do not assume month/day/year or day/month/year ordering.
- Display time zones where they matter and distinguish local time from UTC.
- Use locale-aware sorting and collation for names and text.
- Support locale-specific decimal and grouping separators.
- Keep stored values independent from presentation formatting.
- Avoid parsing user-entered values with assumptions tied to a single locale.

### 13.3 Language and writing systems

- Support Unicode throughout storage, processing, search, and rendering.
- Use appropriate font fallback for supported scripts and symbols.
- Handle diacritics, combining marks, emoji sequences, and non-Latin scripts correctly.
- Support pluralisation and grammatical variation through locale-aware message systems.
- Avoid assembling translated sentences from fragments whose grammar may differ by language.
- Preserve user-entered names and text; do not silently transliterate or alter them.

### 13.4 Right-to-left and bidirectional content

- Mirror layout direction for RTL languages where appropriate.
- Do not blindly mirror icons whose meaning is not directional.
- Handle mixed-direction text, phone numbers, code, identifiers, and URLs correctly.
- Ensure punctuation and embedded values render in a logical order.
- Check alignment, navigation, tables, charts, and keyboard navigation in RTL mode.
- Keep directional controls (such as back/forward) consistent with their meaning and platform convention.

### 13.5 Translation workflow

- Externalise user-facing strings from code.
- Provide translators with context, screenshots, placeholders, and character-limit guidance where relevant.
- Protect variable placeholders and markup from accidental translation.
- Define fallback behavior for missing translations.
- Review translations in the actual interface, not only in a spreadsheet.
- Use professional linguistic review for high-impact, legal, safety, and financial content.

### 13.6 Localisation acceptance checklist

- Supported languages and locales are explicitly listed.
- Text expansion and font fallback have been tested.
- Dates, times, numbers, currency, and sorting are locale-aware.
- RTL and mixed-direction content work correctly where supported.
- Pluralisation and variable substitution are correct.
- No critical text is clipped or ambiguously abbreviated.
- Translations have been reviewed in context.

---

## 14. Part M — Resilience, Performance, and Operational UX

Operational UX describes how the interface communicates when the system is slow, offline, partially available, synchronising, or recovering from failure. The interface must explain what has happened to the user's work and what the user can do next.

### 14.1 Performance feedback

- Give immediate feedback when an action is accepted.
- Use determinate progress only when progress can be measured meaningfully.
- Use indeterminate progress when duration or completion percentage is unknown.
- Do not display fabricated percentages or repeatedly reset progress to imply activity.
- Avoid blocking the entire application for work that can safely continue in the background.
- Keep the interface responsive during long operations.
- Define reasonable loading, timeout, and retry behavior.

### 14.2 Background operations and job management

For long-running work, consider an operation centre or job list that shows:

- Operation name and target.
- Queued, running, paused, completed, partially completed, cancelled, or failed state.
- Progress or elapsed time where meaningful.
- Start time and completion time where useful.
- Cancel, pause, resume, retry, or inspect actions where supported.
- Output location or result summary.
- Error details and recovery guidance.

Clarify whether an operation continues when the user closes a dialog, navigates to another screen, closes a document, or exits the application.

### 14.3 Network and service failures

- Distinguish offline state, server failure, authentication failure, timeout, and validation failure.
- Explain whether user changes are local, pending, submitted, or rejected.
- Preserve work when possible.
- Provide retry only when retry is safe and meaningful.
- Avoid retry loops that consume resources or repeat irreversible actions.
- Communicate degraded functionality and which features remain available.
- Do not present stale data as current; show freshness or last-updated information where it affects decisions.

### 14.4 Saving, synchronisation, and conflicts

- Show whether changes are saved, saving, unsaved, or failed to save.
- Distinguish local save from remote synchronisation.
- Explain conflict resolution in terms the user can understand.
- Do not silently overwrite a newer version of user data.
- Provide comparison or recovery options when concurrent edits conflict.
- Preserve drafts and autosaved work across navigation and recoverable failures.
- Make automatic saving behavior discoverable; do not require users to infer it.

### 14.5 Recovery and data-loss prevention

- Detect and recover from interrupted operations where feasible.
- Warn before closing or replacing unsaved work.
- Offer undo for reversible changes.
- Keep backups or recoverable versions for high-value editing workflows where appropriate.
- Do not use confirmation dialogs indiscriminately; match protection to the impact and reversibility of the action.
- Record enough operation context to explain failure without exposing secrets or sensitive data.

### 14.6 Reliability and degraded states

Define user-visible behavior for:

- No network connection.
- Slow or unstable connection.
- Authentication expired.
- Service unavailable.
- Rate limiting or quota reached.
- Partial response or partial import/export.
- Storage full or permission denied.
- Dependency unavailable.
- Application restart or crash recovery.
- Conflicting or stale data.

Each state should state what happened, what remains available, and the next useful action.

### 14.7 Operational UX acceptance checklist

- Long operations provide truthful and useful status.
- Users can cancel or inspect background work where supported.
- Closing a dialog is not confused with cancelling its operation.
- Offline and failed states preserve work where safe.
- Saved, unsaved, and synchronising states are distinguishable.
- Retries are safe and do not duplicate irreversible work.
- Partial success and partial failure are reported clearly.
- Stale data is identified when freshness matters.
- Crash recovery and data restoration are tested for critical workflows.

---

## 15. Part N — AI Interface Design

AI-enabled interfaces introduce uncertainty, generated content, tool execution, and sometimes actions with external consequences. They must make system capabilities and limitations understandable while keeping the user in control.

### 15.1 Make AI involvement clear

- Identify when content, recommendations, summaries, or decisions are generated or materially assisted by AI.
- Do not present generated content as verified fact unless it has been checked against reliable sources.
- Distinguish user-authored, system-authored, retrieved, and AI-generated material where the distinction affects trust or workflow.
- Explain what the AI feature does and what it does not do.
- Avoid anthropomorphic claims that imply human understanding, emotion, or responsibility where that would mislead users.

### 15.2 Input and prompt design

- Make the expected input clear and provide useful examples where needed.
- Support editing, clearing, and reusing prompts.
- Preserve user input when generation fails.
- Show relevant constraints such as file types, size limits, context limits, or supported operations.
- Make attached files and selected context visible before submission.
- Allow users to remove or replace context before the AI processes it.
- Distinguish instructions from quoted or attached untrusted content when the workflow requires it.

### 15.3 Streaming, waiting, and progress

- Show that a request has been accepted and is processing.
- Distinguish generation in progress from tool execution, retrieval, and final completion.
- Allow cancellation when supported and explain when cancellation cannot stop an already-started external action.
- Do not imply that partial streamed text is a verified final answer.
- Preserve partial results when useful, while identifying them as incomplete.
- Provide clear retry behavior for transient failures.

### 15.4 Sources, provenance, and uncertainty

- Show source references when the feature relies on retrieved information or external documents.
- Make citations open the relevant source or identifiable excerpt where possible.
- Distinguish a source citation from a claim that the source independently verifies the generated statement.
- Communicate uncertainty when it materially affects user decisions.
- Identify missing context, unsupported claims, and unavailable sources rather than hiding them.
- Show the date or freshness of time-sensitive information where relevant.
- Make it possible to inspect the source material used for important outputs when privacy and permissions allow.

### 15.5 User control and correction

- Allow users to edit, reject, regenerate, compare, or refine generated content.
- Provide targeted feedback controls that do not force the user to restart the task.
- Make undo and version history available for consequential edits where appropriate.
- Preserve the original user content when AI rewrites or transforms it.
- Clearly separate suggestions from committed changes.
- Do not silently replace user-authored material with generated content.

### 15.6 Tool use and agentic actions

When an AI system can call tools or act on external systems:

- Show what action is proposed and what resource it will affect.
- Explain relevant consequences before commitment.
- Require explicit user approval for high-impact, irreversible, financial, legal, security-sensitive, or externally visible actions unless the user has configured a clear and appropriately scoped automation policy.
- Show progress and results for tool calls.
- Distinguish a proposed action, an action in progress, a completed action, and a failed action.
- Provide cancellation where technically possible.
- Maintain an understandable activity history for important actions.
- Make permission scope and connected accounts visible.
- Avoid suggesting that an action succeeded until the external system confirms success.

### 15.7 Privacy and data handling

- Explain what user content is sent to AI services and why.
- Make relevant retention, training, sharing, and account settings understandable without overwhelming the user.
- Provide controls to inspect and remove context where supported.
- Avoid including secrets or unnecessary personal data in prompts and tool calls.
- Respect file permissions and access boundaries.
- Keep sensitive content out of notifications, logs, and analytics unless explicitly required and appropriately protected.

### 15.8 AI failure and safety states

Design visible behavior for:

- No answer or an empty result.
- Low-confidence or ambiguous output.
- Unsupported task or unavailable capability.
- Source retrieval failure.
- Tool permission denied.
- Tool execution failure or timeout.
- Partial completion.
- Conflicting instructions or untrusted source content.
- Policy-restricted request.
- Rate limit or quota reached.

Messages should explain the limitation without fabricating a result. Offer a safe next step where appropriate.

### 15.9 AI interface acceptance checklist

- AI-generated or AI-assisted content is identifiable where relevant.
- User input and selected context are visible and editable before execution.
- Sources and provenance are presented when applicable.
- Uncertainty and unsupported claims are not hidden.
- Generated edits remain reviewable and reversible where appropriate.
- External actions show intent, target, progress, and outcome.
- Consequential actions have suitable approval and permission controls.
- Privacy and data handling are explained.
- Failures and partial results are clearly distinguished from success.

---

## 16. Part O — UX Quality Assurance and Governance

UX quality must be validated systematically. A design review alone cannot establish that an interface is usable, accessible, reliable, or effective in real conditions.

### 16.1 Validation dimensions

| Area | What to validate | Example evidence |
|---|---|---|
| Usability | Users can complete important tasks | Observed task completion and error patterns. |
| Accessibility | Supported users and assistive technologies can operate the product | WCAG/platform audit and manual testing. |
| Consistency | Screens and components follow shared rules | Design-system review and component checks. |
| Responsiveness | Layouts work across supported sizes and input modes | Viewport, zoom, and device testing. |
| Performance | The interface responds within acceptable product targets | Measured load and interaction latency. |
| Reliability | Failure and recovery are understandable | Failure-injection and recovery tests. |
| Privacy and trust | Data use and consequences are clear | Permission, consent, and data-flow review. |
| Internationalisation | Locales and writing systems work correctly | Translation, RTL, and formatting tests. |
| Maintainability | Shared behavior remains predictable as the product grows | Component reuse, documentation, and regression tests. |

### 16.2 Usability testing

- Define the user group, task, starting state, and success criterion before each test.
- Observe representative users performing realistic tasks.
- Avoid leading users toward the expected interaction.
- Record completion, time, errors, hesitation, confusion, and recovery behavior.
- Include first-time and experienced users when both groups matter.
- Test critical workflows after substantial changes, not only before the initial release.
- Treat analytics as supporting evidence, not a replacement for observing users.

### 16.3 Quantitative measures

Choose measures that correspond to product goals. Useful examples include:

- Task completion rate.
- Time on task.
- Error and recovery rate.
- Abandonment rate.
- Search success and refinement rate.
- Frequency of undo or correction.
- Support requests associated with a workflow.
- Accessibility defects by severity and affected task.
- Interaction latency and operation completion time.
- Data-loss, conflict, and failed-save rates.

Define measurement windows, denominators, and segment comparisons. Do not optimise a metric in a way that worsens the user's actual outcome.

### 16.4 Design and implementation reviews

Review at multiple stages:

1. **Requirement review:** purpose, users, constraints, success criteria, and risks are clear.
2. **Information architecture review:** navigation, grouping, terminology, and task flow are coherent.
3. **Interaction review:** states, input methods, errors, cancellation, and recovery are specified.
4. **Visual review:** hierarchy, spacing, contrast, density, and consistency are correct.
5. **Accessibility review:** semantics, keyboard, focus, targets, assistive technology, and reflow are addressed.
6. **Implementation review:** behavior matches the specification and uses shared components appropriately.
7. **Release review:** critical workflows, failure states, and regression tests pass.

### 16.5 Test coverage strategy

Use a combination of:

- Automated component and integration tests.
- Visual regression tests for stable, high-value layouts.
- Keyboard and accessibility automation.
- Manual screen-reader and assistive-technology testing.
- Responsive viewport and zoom testing.
- Cross-platform and cross-version testing where supported.
- Usability sessions with representative users.
- Operational testing for slow networks, unavailable services, and interrupted work.

Automated checks are valuable but cannot prove that a design is understandable or that a user can complete a task.

### 16.6 Severity and release gates

Classify findings by impact and likelihood. A practical severity model is:

- **Critical:** blocks a core task, causes serious data loss, creates a major accessibility barrier, or exposes users to substantial harm.
- **High:** prevents an important workflow or affects a broad group of users without a reasonable workaround.
- **Medium:** causes meaningful friction, repeated errors, or a limited workaround burden.
- **Low:** cosmetic inconsistency or minor inconvenience with little effect on task completion.

Define release gates for the product. Critical issues should normally block release. Any exception should be documented, risk-assessed, time-bounded, and approved by the accountable owner.

### 16.7 Governance and continuous improvement

- Assign owners for design-system foundations, component libraries, accessibility, and UX research.
- Maintain a record of design decisions and significant exceptions.
- Reassess guidance when platforms, standards, user needs, or product capabilities change.
- Review support feedback, analytics, and usability findings after release.
- Track known UX debt with an owner and priority.
- Do not treat a one-time checklist pass as permanent proof of quality.

---

## 17. Part P — Anti-patterns and Common Design Failures

The anti-patterns in earlier sections apply to individual widgets and screens. This section consolidates cross-product failures that often emerge when components are combined or when a product grows.

### 17.1 Information and navigation anti-patterns

- Navigation reflects internal organisational structure rather than user tasks.
- The same destination has different names in different parts of the product.
- Users lose their place after opening details or completing an action.
- Important status is hidden in a disconnected panel.
- Excessive nesting makes key information difficult to discover.
- Search and filtering have unclear or conflicting scopes.

### 17.2 Interaction anti-patterns

- Focus, hover, active, and selected states look identical.
- A control changes data without feedback or confirmation of the result.
- A long-running action blocks unrelated work unnecessarily.
- Cancellation closes a dialog but does not stop the operation, without telling the user.
- A disabled control gives no explanation when the reason is not obvious.
- A modal is used to display routine details or non-blocking information.
- Drag-and-drop is the only way to perform an operation.
- A tooltip contains essential instructions or actions.

### 17.3 Form and data anti-patterns

- Placeholder text is the only label.
- Errors appear far from the relevant field or erase valid user input.
- A numeric control is used for values that are identifiers rather than quantities.
- A chart obscures exact values needed for a decision.
- A table has ambiguous units, hidden filters, or unclear selection behavior.
- A dashboard contains many metrics without a decision-oriented hierarchy.
- Missing data is presented as zero or as a valid value.

### 17.4 Design-system anti-patterns

- Raw colors and spacing values proliferate without semantic roles.
- Components have undocumented or contradictory state behavior.
- Shared components are copied and modified independently across features.
- A component API exposes too many unrelated boolean flags.
- Visual consistency is enforced even when it conflicts with different task needs.
- Exceptions accumulate without owners or rationale.

### 17.5 Professional desktop anti-patterns

- The application assumes every user wants the same fixed workspace.
- Restored panels or windows can appear off-screen.
- Keyboard shortcuts conflict or cannot be discovered.
- Closing a document silently discards unsaved work.
- Dense tables are made compact by sacrificing readability or target size.
- Floating windows obscure the active work area without clear management.

### 17.6 AI interface anti-patterns

- Generated content is presented as verified without evidence.
- AI actions are performed externally without clear scope or user authorisation.
- A streamed partial result is presented as final.
- The interface hides whether a tool action actually succeeded.
- Users cannot inspect, correct, or undo generated changes.
- Source references are decorative or do not lead to the relevant material.
- AI limitations and data-handling behavior are concealed.

### 17.7 Product-level anti-patterns

- Optimising click count while increasing error risk or reducing comprehension.
- Adding features without reviewing the primary task structure.
- Treating accessibility as a final audit instead of an input to design.
- Using analytics without checking the actual user experience.
- Requiring confirmation for every action while failing to protect truly destructive actions.
- Shipping critical workflows without testing failure and recovery states.

---

## 18. Part Q — Complete Design Evaluation Framework

Use this framework to move from requirements to a design that can be implemented and verified. It is intended as a repeatable process, not a rigid waterfall. Teams may revisit earlier stages as new evidence appears.

### 18.1 Stage 1 — Understand the problem

Document:

- Primary user groups and relevant accessibility needs.
- User goals and jobs-to-be-done.
- Environment, device, platform, and input constraints.
- Current workflow and known pain points.
- Data sensitivity, safety, legal, and privacy constraints.
- Business and operational constraints.
- Measurable success criteria.

**Gate:** The problem and intended user outcome can be stated clearly, and assumptions are identified.

### 18.2 Stage 2 — Define information and workflow

Document:

- Screen and navigation inventory.
- Information architecture and terminology.
- User journeys and task sequence.
- Entry and exit points.
- Primary and secondary actions for each task context.
- Data requirements and permissions.
- Empty, loading, partial, error, success, and degraded states.

**Gate:** Users can understand how to reach, complete, and leave the workflow.

### 18.3 Stage 3 — Specify interactions and components

Document:

- Widget choices and why they match the task.
- Component anatomy, variants, and state models.
- Keyboard, pointer, touch, and assistive-technology behavior.
- Validation and error handling.
- Cancellation, undo, and recovery.
- Design tokens and shared patterns.
- Responsive and platform-specific adaptations.

**Gate:** Every essential interaction has a defined, testable behavior.

### 18.4 Stage 4 — Compose and prototype

Create:

- Low-fidelity structure or wireframes.
- Visual hierarchy and layout specification.
- Representative responsive or adaptive layouts.
- Interaction prototype for non-trivial workflows.
- Content, labels, help text, and error messages.
- High-risk state and failure prototypes.

**Gate:** The design communicates the task, supports the main workflow, and exposes important states.

### 18.5 Stage 5 — Validate

Perform:

- Five-second comprehension test where relevant.
- First-click or first-action test.
- Realistic task-completion testing.
- Error and recovery testing.
- Keyboard and assistive-technology testing.
- Responsive, zoom, and localisation testing.
- Performance and operational failure testing.
- Consistency review against the design system.

**Gate:** Critical tasks meet the agreed success criteria, and high-impact defects have been resolved or formally accepted.

### 18.6 Stage 6 — Implement and release

Verify:

- Implemented controls match their interaction contracts.
- Shared components and semantic tokens are used appropriately.
- Accessibility semantics and platform APIs are present.
- Telemetry and analytics respect privacy and consent requirements.
- Loading, empty, error, offline, and recovery states are implemented.
- Automated and manual regression tests pass.
- Release notes and user guidance cover meaningful behavior changes.

**Gate:** The implemented product meets the agreed functional, UX, accessibility, and operational acceptance criteria.

### 18.7 Stage 7 — Observe and improve

After release:

- Review task completion, error, abandonment, and support patterns.
- Collect qualitative user feedback.
- Check accessibility regressions.
- Inspect performance and operational reliability.
- Identify confusing terminology and repeated workarounds.
- Prioritise improvements by user impact and frequency.
- Update the design system and this reference when recurring lessons emerge.

**Gate:** Ownership exists for identified problems and the next improvement cycle is prioritised.

### 18.8 Design review record template

Use the following record for a major screen or workflow:

| Field | Required information |
|---|---|
| Feature/workflow | Name and scope. |
| User and context | Primary users, devices, environment, and input methods. |
| User goal | What the user is trying to accomplish. |
| Success criterion | Observable evidence that the goal was achieved. |
| Primary task context | Main task and relevant secondary workflows. |
| Components | Selected controls and design-system references. |
| Interaction contract | States, inputs, focus, validation, cancellation, recovery. |
| Accessibility target | Applicable standard and platform requirements. |
| Responsive behavior | Supported sizes, layouts, and information priorities. |
| Failure states | Loading, empty, error, offline, partial, and recovery behavior. |
| Risks | Data loss, privacy, security, safety, and operational risks. |
| Validation | Tests performed and evidence collected. |
| Known limitations | Unresolved issues, workarounds, owner, and target date. |
| Approval | Accountable reviewer and decision. |

### 18.9 Final release checklist

1. The user goal and success criteria are clear.
2. Navigation and information hierarchy support the workflow.
3. Widget choices match task semantics, cardinality, risk, and context.
4. Every essential interaction has a documented behavior.
5. Loading, empty, partial, error, success, and degraded states are implemented.6. Accessibility and platform requirements have been tested.
7. Responsive, desktop, and multi-window behavior are validated where relevant.
8. Localisation and RTL behavior are tested where supported.
9. Data freshness, background operations, and recovery are understandable.
10. AI-generated content and external actions are transparent and appropriately controlled where relevant.
11. Privacy, security, and destructive-action safeguards have been reviewed.
12. Realistic user tasks have been tested and critical findings resolved.
13. Performance and reliability meet agreed product targets.
14. Documentation, ownership, and known limitations are recorded.

---

## 19. References and Further Reading

Use primary standards and platform documentation as the authoritative source for technical conformance. This reference gives design guidance; it does not replace legal advice, platform-specific requirements, or the complete text of a standard.

### Accessibility standards and guidance

- [W3C — Web Content Accessibility Guidelines (WCAG) 2.2](https://www.w3.org/TR/WCAG22/)
- [W3C WAI — WCAG 2 Overview and current status](https://www.w3.org/WAI/standards-guidelines/wcag/)
- [W3C WAI — WCAG 2 FAQ](https://www.w3.org/WAI/standards-guidelines/wcag/faq/)
- [W3C WAI — ARIA Authoring Practices Guide](https://www.w3.org/WAI/ARIA/apg/)
- [W3C WAI — Developing a Keyboard Interface](https://www.w3.org/WAI/ARIA/apg/practices/keyboard-interface/)
- [W3C WAI — Understanding WCAG 2.2](https://www.w3.org/WAI/WCAG22/Understanding/)

### Applying this reference

- WCAG 2.2 is the current published WCAG 2 Recommendation referenced by this edition. WCAG 3.0 remains work in progress; check the W3C status before relying on draft material.
- For products used in the European Union, identify the legal scope and applicable edition of EN 301 549 and other relevant requirements for the product and service category.
- For native desktop and mobile applications, consult the current accessibility, interaction, and human-interface guidance for each supported operating system and toolkit.
- For specific widgets, prefer native semantic controls and consult the platform's official component and accessibility documentation before building a custom equivalent.

---

## Closing Summary

**Excellent UI/UX is user-centered, clear, consistent, accessible, forgiving, efficient, trustworthy, resilient, and continuously tested.**

- **Elements** are chosen by role and need, not by novelty.
- **Principles** guide every decision: clarity, consistency, feedback, error prevention, recognition, accessibility, performance, and trust.
- **Widgets** are chosen by task semantics first, then cardinality, risk, frequency, and context; prefer standard controls when they satisfy the need.
- **Screens** are composed as task-oriented groups with clear hierarchy, meaningful grouping, designed flows, and explicit states.
- **Design systems** provide reusable tokens, components, patterns, and governance.
- **Interactions** define behavior across input methods, focus, validation, cancellation, and recovery.
- **Professional applications** support complex workspaces without sacrificing clarity or accessibility.
- **Data displays** communicate accurate information and support the user's analytical task.
- **Accessibility and localisation** are built into design and implementation from the beginning.
- **Operational UX** explains background work, failures, synchronisation, and recovery.
- **AI interfaces** make generated content, uncertainty, sources, tool actions, and user control explicit.
- **Quality assurance** validates the complete user experience through measurable criteria and real workflows.

The best interface makes the right action understandable, prevents avoidable mistakes, and makes recovery possible when things go wrong.