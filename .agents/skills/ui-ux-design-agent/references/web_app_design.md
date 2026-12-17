# Web Application Design Guidelines

**Version:** 1.0  
**Updated:** 2026-12-17  
**Applies to:** Browser-based websites, web applications, browser-delivered productivity tools, and Progressive Web Apps (PWAs)

## 1. Purpose and relationship to the master guide

This document defines platform-specific design guidance for browser-based products. It supplements `ui_ux_principles.md`; it does not replace the universal principles, `design_system_standards.md`, or `accessibility_standards.md`.

A PWA remains a web application. Installation, caching, offline support, and app-like presentation may add capabilities, but do not remove the need to respect browser navigation, web semantics, security boundaries, and web accessibility.

## 2. Design for the web runtime

- Treat the browser as part of the user's environment, not as a blank operating-system window.
- Use semantic HTML elements for links, buttons, forms, headings, lists, tables, dialogs, and navigation wherever they match the purpose.
- Use a link for navigation and a button for an action. Preserve expected open-in-new-tab, copy-link, browser history, and context-menu behavior.
- Do not imitate browser chrome or obscure browser controls.
- Avoid disabling native browser behaviors such as zoom, text selection, keyboard shortcuts, or context menus without a compelling, documented reason.
- Keep URLs meaningful and stable enough to support sharing, bookmarking, refresh, and direct navigation where the product's information model permits.
- Use the browser's built-in capabilities instead of rebuilding them without a clear user benefit.
- Treat browser compatibility, privacy controls, extensions, password managers, autofill, and assistive technologies as part of the product environment.

## 3. Information architecture and navigation

### 3.1 Navigation model

- Establish a stable global navigation model for the product's major areas.
- Use page navigation for distinct destinations, tabs for closely related peer views, and in-page anchors for long documents or sections.
- Use breadcrumbs for deep hierarchical locations where users need to understand or traverse the path.
- Keep the active destination visible and provide a clear page title.
- Preserve browser Back and Forward behavior. Do not trap users in an application-only history stack.
- Make important views addressable with a URL when that supports sharing, bookmarking, collaboration, or reliable re-entry.
- Restore navigation and scroll context appropriately after refresh, Back/Forward, or returning from a detail view.

### 3.2 Search and command navigation

- Put search where users expect to find it and preserve the query in the URL when the search state should be shareable or restorable.
- Keep filters, sort order, pagination, and result counts understandable and consistent.
- Use a command palette as a supplementary power-user facility, not as the only way to discover core functionality.
- Ensure menus, popovers, and autocomplete work with keyboard, pointer, touch, and assistive technology.

## 4. Responsive web layout

### 4.1 General rules

- Design for a continuous range of viewport sizes; do not target only a few named devices.
- Let content determine breakpoints. Change the layout when content becomes cramped or loses a usable hierarchy.
- Prefer fluid grids, flexible containers, relative sizing, and modern layout primitives over fixed-width page canvases.
- Set readable maximum line lengths for long-form text and avoid excessively wide reading columns.
- Prevent horizontal page scrolling for ordinary text and forms. Allow intentional horizontal scrolling for data sets or specialized canvases only when its purpose is obvious and usable.
- Ensure images, video, tables, code blocks, and embedded content cannot unexpectedly overflow their containers.
- Support text zoom and browser zoom without clipping, overlap, or loss of functionality.
- Test at narrow widths, wide widths, high zoom, large text, and intermediate widths—not just standard device presets.

### 4.2 Content and navigation reflow

- Reorder content only when the new reading and keyboard order remains logical.
- Collapse navigation carefully; keep the current location and the existence of other destinations discoverable.
- Avoid replacing a desktop navigation bar with an unlabeled icon-only menu.
- Keep primary task controls available without requiring hover.
- Ensure sticky headers, cookie notices, chat widgets, and fixed action bars do not cover content or focused controls.

### 4.3 Responsive data and complex tools

- Do not shrink a complex desktop data grid until text and controls become unusable.
- Choose an intentional narrow-screen strategy: priority columns, row-to-detail navigation, horizontal scrolling with clear affordances, or a dedicated compact presentation.
- Preserve record identity while users inspect secondary fields.
- Reconsider whether bulk operations, multi-column filters, and advanced query builders should become progressive-disclosure panels on narrow screens.
- Keep chart labels, legends, tooltips, and data tables usable on touch screens and with screen readers.

## 5. Web interaction patterns

- Use native form controls where they meet the need; custom controls must preserve semantic roles, keyboard behavior, focus, and validation.
- Do not make hover the only way to reveal an action or important information.
- Use pointer, keyboard, and touch event handling without breaking browser text selection, scrolling, zooming, or assistive technology.
- Ensure dialogs have a clear accessible name, logical focus entry, contained keyboard navigation when modal, Escape/cancel behavior where appropriate, and focus restoration.
- Ensure menus and listboxes follow an established keyboard pattern; do not invent key handling that conflicts with browser conventions.
- Avoid custom scroll containers unless their usability and keyboard behavior are fully tested.
- Confirm before high-impact destructive actions; for reversible actions, prefer clear undo where appropriate.
- Do not show a toast as the only record of an important error or required decision.

## 6. Forms, validation, and browser assistance

- Use visible, persistent labels. A placeholder is not a label.
- Use correct input types and autocomplete tokens so browsers and password managers can assist users.
- Group related fields with headings, fieldsets, and legends where appropriate.
- State required/optional status, format, length, units, and constraints before submission.
- Validate at useful times. Avoid announcing errors on every keystroke when that creates noise.
- Put error messages near the relevant field and provide a summary for long or complex forms.
- Preserve entered values when validation or server submission fails.
- Set focus to an error summary or the first invalid field when appropriate, without unexpectedly moving focus during routine input.
- Use browser autofill and paste rather than blocking them for cosmetic reasons.
- Use input masks only when they help and do not prevent editing, international formats, or assistive-technology use.

## 7. Web-specific states and resilience

Design and implement these states for every meaningful route and asynchronous region:

- Initial load and route transition.
- Empty search or empty collection.
- Partial response and missing optional fields.
- Validation failure and server-side rejection.
- Network timeout, service unavailable, and retry.
- Offline or stale cached content where supported.
- Authentication expiry and permission denial.
- Upload/download progress, cancellation, and failure.
- Conflict, duplicate submission, and idempotent retry.
- Successful completion and the next step.

Requirements:

- Use skeletons only when they represent the actual expected content structure; otherwise use a concise loading status.
- Prevent duplicate submissions while an operation is being committed, but do not make a failed request impossible to retry.
- Distinguish stale cached data from current server data when freshness matters.
- Do not imply that an operation succeeded until the server or local transaction has confirmed it.
- Preserve drafts and form state across recoverable failures where feasible.

## 8. Browser accessibility and semantics

- Use semantic landmarks and a logical heading hierarchy.
- Provide a skip link where repeated navigation would otherwise impede keyboard users.
- Ensure every interactive control has a meaningful accessible name, role, state, and value.
- Ensure visible focus and meaningful focus order after responsive reflow.
- Use native HTML semantics before ARIA. ARIA does not add behavior by itself.
- Follow WAI-ARIA Authoring Practices for custom composite widgets.
- Ensure live updates are announced without overwhelming screen-reader users.
- Support zoom, reflow, reduced motion, forced colors/high contrast where applicable, and text-spacing overrides.
- Meet the product's declared WCAG target; this package uses WCAG 2.2 AA as the default web design target, subject to legal and contractual analysis.

Refer to `accessibility_standards.md` for detailed criteria and verification.

## 9. Performance, privacy, and security UX

- Optimise the initial useful experience, not only total page-load time.
- Reserve space for media and asynchronous content to reduce layout shift.
- Load media appropriate to the viewport and connection; avoid sending desktop-sized assets to small screens unnecessarily.
- Communicate expensive, long-running, or quota-consuming operations before commitment.
- Request browser permissions only when the user invokes a feature that needs them; explain the benefit in context.
- Do not mimic browser permission dialogs or mislead users about the scope of access.
- Make cookie, analytics, and tracking choices clear and non-manipulative where consent is required.
- Keep authentication, session expiry, account recovery, and security-sensitive actions understandable.
- Protect against accidental form resubmission and explain when a session has expired.

## 10. PWA and installable web application considerations

Only claim PWA capabilities that are implemented and tested.

- Provide a valid web app manifest and coherent app name, icon, start URL, scope, and display behavior where installation is supported.
- Explain installation at an appropriate point; do not repeatedly interrupt users with install prompts.
- Design app icons and launch behavior for the target operating systems.
- Use service workers and caching deliberately, with cache versioning and clear invalidation rules.
- Define what works offline, what becomes read-only, what is queued, and what cannot proceed.
- Explain pending synchronisation and resolve conflicts without silently overwriting user work.
- Design notification permission and push-notification opt-in as user-controlled choices.
- Provide a safe update strategy that does not unexpectedly discard unsaved work.
- Verify how the installed experience handles external links, authentication, file handling, and OS-level navigation.

A service worker or manifest alone does not guarantee useful offline behavior or a good installed experience.

## 11. Browser and device validation matrix

At minimum, define and test:

| Dimension | Cases |
|---|---|
| Browser engines | Every supported engine and browser family declared by the product. |
| Viewport | Narrow phone, wide phone, tablet, compact desktop window, standard desktop, wide display. |
| Input | Keyboard, mouse, touch, trackpad, assistive technology. |
| Display | Zoom, text scaling, high contrast/forced colors, reduced motion. |
| Network | Fast, high latency, intermittent, offline when supported. |
| State | Fresh session, returning session, expired session, empty, partial, error, success. |
| Content | Long translated strings, right-to-left, large tables, long titles, missing images. |

## 12. Web application release checklist

- [ ] URLs, refresh, deep links, Back, and Forward behave predictably.
- [ ] Semantic HTML and link/button distinctions are correct.
- [ ] Responsive behavior works at intermediate and supported viewport sizes.
- [ ] Zoom, text resizing, reflow, and focus visibility are verified.
- [ ] Forms support autofill, paste, clear labels, validation, and recovery.
- [ ] Keyboard and screen-reader workflows complete without a pointer.
- [ ] Sticky UI does not obscure content or focus.
- [ ] Tables, charts, search, filters, and bulk actions have a narrow-screen strategy.
- [ ] Loading, empty, partial, offline, error, success, and authentication states are specified.
- [ ] PWA/install/offline claims are accurate and tested where applicable.
- [ ] Browser compatibility and performance targets are met.
- [ ] Permission, cookie, privacy, and security experiences are transparent.

## 13. Authoritative references

- [MDN — Responsive web design](https://developer.mozilla.org/en-US/docs/Learn_web_development/Core/CSS_layout/Responsive_Design)
- [MDN — Progressive web apps](https://developer.mozilla.org/en-US/docs/Web/Progressive_web_apps)
- [MDN — Offline and background operation for PWAs](https://developer.mozilla.org/en-US/docs/Web/Progressive_web_apps/Guides/Offline_and_background_operation)
- [W3C — WCAG 2.2](https://www.w3.org/TR/WCAG22/)
- [W3C WAI — ARIA Authoring Practices Guide](https://www.w3.org/WAI/ARIA/apg/)
- [WHATWG — HTML Standard](https://html.spec.whatwg.org/)
- [web.dev — Learn web performance](https://web.dev/learn/performance/)

## 14. Relationship to other guides

- Universal interaction, screen-composition, and evaluation principles: `ui_ux_principles.md`.
- Shared tokens and component contracts: `design_system_standards.md`.
- Accessibility requirements and test practices: `accessibility_standards.md`.
- Smartphone web layouts: apply this guide plus `mobile_app_design.md` for touch ergonomics and phone context.
- Tablet web layouts: apply this guide plus `tablet_app_design.md` for adaptive large-screen and mixed-input behavior.