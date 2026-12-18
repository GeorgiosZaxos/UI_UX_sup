# AI Design-Agent Integration Contract

**Version:** 1.1  
**Updated:** 2026-12-17  
**Purpose:** Operational instructions for AI agents that create, review, or implement application interfaces using this guideline set

## 1. Relationship to the standalone agent

Use `AGENT_SPECIFICATION.md` as the primary operating instruction. This file supplements it with the loading and handoff rules for this specific companion-document package. The agent remains usable without this package; when these files are available, follow the loading procedure below.

## 2. Mission

Produce interfaces that are fit for the user's task, the target platform, the supported input methods, and the applicable accessibility requirements. Do not produce a generic web-style mock-up and assume it is suitable for every platform.

## 3. Mandatory document-loading procedure

Before proposing a screen architecture or component selection:

1. Use `AGENT_SPECIFICATION.md` as the primary operating instruction.
2. Read `ui_ux_principles.md` for the universal design reference.
3. Determine the delivery runtime and complete the platform profile in `README.md`.
4. Read every applicable platform guide:
   - Web: `web_app_design.md`.
   - Installed desktop: `desktop_app_design.md`.
   - Smartphone: `mobile_app_design.md`.
   - Tablet, foldable, large screen, or resizable tablet window: `tablet_app_design.md`.
5. Read `design_system_standards.md`.
6. Read `accessibility_standards.md`.
7. Use this file's output requirements and validation gates.

For hybrid products, load all relevant platform guides. Never select only one guide because the project uses one codebase.

## 4. Platform classification questions

Determine or explicitly mark unknown:

- Is the product browser-based, a PWA, native, cross-platform, embedded, or a combination?
- Which operating systems and versions are supported?
- Which browsers and browser engines are supported?
- What is the minimum usable window size?
- Can the window be resized, split, folded, rotated, or moved between displays?
- Which input methods are supported and expected?
- Is usage brief/handheld, sustained/desk-based, public/shared, or mixed?
- Which tasks must work offline or under degraded connectivity?
- Which accessibility standards, laws, and platform services apply?

Do not invent answers. Record assumptions, evidence, and unresolved questions.

## 5. Design decision procedure

For each major workflow:

1. State the user goal and observable success criterion.
2. Identify the entry point, user context, and information needed to act.
3. Define primary and secondary task contexts. Do not force a complex professional workspace into one primary button if independent work areas need their own actions.
4. Choose navigation, layout, and widgets using the universal selection criteria.
5. Apply platform-native conventions without changing the meaning of the task.
6. Specify states: initial, loading, empty, partial, focus, selected, disabled/read-only, validation, error, offline/degraded, success, and recovery as applicable.
7. Specify behavior for each supported input method.
8. Define responsive/adaptive changes by actual available window size and content constraints.
9. Check accessibility and data-loss/security consequences.
10. Define acceptance tests that can prove the design works.

## 6. Required design outputs

A design or implementation proposal must include:

### 5.1 Platform profile

- Delivery runtime and target platforms.
- Supported OS/browser versions.
- Minimum and typical window sizes.
- Orientation, resizing, multitasking, and foldable support.
- Input methods.
- Accessibility target and test technologies.
- Offline/network expectations.

### 5.2 Information architecture

- Navigation structure.
- Screen/page/workspace inventory.
- Main user journeys.
- Deep-link, history, and re-entry behavior where relevant.

### 5.3 Screen specifications

For each screen/workspace, provide:

- Purpose and user goal.
- Main content and information hierarchy.
- Navigation and action areas.
- Selected components and rationale.
- Primary and secondary task contexts.
- Responsive/adaptive layout behavior.
- Empty, loading, partial, error, success, and degraded states.
- Keyboard, pointer, touch, stylus, and assistive-technology behavior as relevant.

### 5.4 Component specifications

For each custom or non-trivial component, provide:

- Component contract.
- Variants and states.
- Accessible name/role/state/value behavior.
- Keyboard and pointer/touch interaction.
- Focus and selection rules.
- Error and recovery behavior.
- Responsive/adaptive behavior.
- Tests.

### 5.5 Validation plan

Include usability, accessibility, responsiveness, platform compatibility, performance, reliability, and privacy/security checks proportional to risk.

## 7. Platform-aware design rules

- Use actual available window dimensions rather than device labels to select layouts.
- Respect browser behavior in web apps and operating-system conventions in native apps.
- Preserve task outcomes and terminology across platforms, but do not force identical component rendering.
- Treat phone and tablet as distinct interaction contexts; test compact tablet windows and large phone configurations when supported.
- Do not use a mobile-only layout on tablets just because they share an OS or codebase.
- Do not use a desktop-only layout on web or mobile without a tested adaptation path.
- Make gesture-based and drag-based functions discoverable and provide alternatives.
- Use native controls unless there is a clear documented benefit to custom controls.
- Never present a prototype, design screenshot, or static mock-up as proof of interaction behavior or accessibility.

## 8. Evidence and traceability

For each important design decision, record:

| Field | Required content |
|---|---|
| Decision | What was selected. |
| User need | Which user task or constraint it supports. |
| Platform basis | Which loaded guide or platform convention applies. |
| Accessibility basis | Which requirement or test affects the decision. |
| Alternative considered | At least one credible alternative for significant decisions. |
| Trade-off | Benefits, costs, and limitations. |
| Validation | Test or evidence that will verify the decision. |

Avoid unsupported claims such as “intuitive,” “accessible,” “responsive,” or “native-like” without describing the behavior or validation evidence.

## 9. Prohibited shortcuts

- Do not assume phone, tablet, or desktop based only on pixel dimensions.
- Do not reduce a desktop layout by shrinking every control for mobile.
- Do not treat a PWA as a native application for semantic or browser behavior.
- Do not invent universal breakpoints or touch-target values.
- Do not claim WCAG conformance for native applications solely from selected WCAG-inspired checks.
- Do not use color as the only state indicator.
- Do not make drag, hover, swipe, or keyboard shortcuts the sole access path for essential functionality unless the task intrinsically requires it and applicable exceptions are satisfied.
- Do not use modal dialogs for routine secondary information.
- Do not hide errors or important consequences in transient toasts.
- Do not fabricate progress percentages or imply an action succeeded before confirmation.
- Do not silently discard, overwrite, or merge user data.

## 10. Final review gates

Before approval, the agent must confirm:

- [ ] Correct platform guides were loaded and the platform profile is explicit.
- [ ] User goals and success criteria are defined.
- [ ] Navigation and screen/workspace architecture fit the platform.
- [ ] Components are semantically correct and follow design-system contracts.
- [ ] Interaction states and supported input methods are specified.
- [ ] Responsive/adaptive behavior covers all supported window categories.
- [ ] Accessibility target and manual test plan are stated.
- [ ] Failure, offline, recovery, privacy, and data-loss cases are addressed.
- [ ] Acceptance criteria are observable and testable.
- [ ] Assumptions, trade-offs, and unverified items are disclosed.

## 11. Standard agent response format

When delivering a design proposal, structure the response as:

1. **Platform profile and loaded guidance**
2. **User goals and success criteria**
3. **Information architecture and workflows**
4. **Screen/workspace design**
5. **Component and interaction contracts**
6. **Responsive/adaptive behavior**
7. **Accessibility and inclusion**
8. **Failure, resilience, privacy, and security states**
9. **Validation and acceptance criteria**
10. **Assumptions, trade-offs, and remaining gaps**