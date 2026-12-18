# Cross-Platform Accessibility Standards

**Version:** 1.0  
**Updated:** 2026-12-17  
**Applies to:** Web, desktop, smartphone, tablet, embedded, and hybrid applications

## 1. Purpose and conformance boundaries

Accessibility is a product quality requirement, not a visual theme or a final testing phase. It must shape requirements, content, information architecture, component contracts, implementation, and release decisions.

This guide establishes a cross-platform process. It distinguishes normative conformance requirements from platform recommendations and internal usability targets:

- **Normative requirement:** a success criterion or legal/contractual obligation that applies to the product and jurisdiction.
- **Platform requirement/recommendation:** behavior or implementation guidance from the operating system, browser, toolkit, or assistive-technology ecosystem.
- **Product target:** an additional usability goal selected by the product team; it must not be presented as a WCAG requirement unless it is one.

### 1.1 Web content

Use **WCAG 2.2 Level AA** as the default design and evaluation target for web content unless applicable law, contract, procurement requirements, or product policy requires a different or stricter target. Evaluate the full applicable success criteria and conformance conditions; passing a few automated checks is not proof of conformance.

### 1.2 Native desktop and mobile software

Use platform accessibility APIs and current native guidance for Windows, macOS, Linux desktop environments, iOS, and Android. WCAG principles can be useful for native software, but a team must not claim WCAG conformance for a native application solely because it applied selected WCAG checks. Identify the actual applicable standard, platform requirements, and legal scope.

### 1.3 Legal and procurement scope

For products supplied in regulated markets, identify applicable laws and harmonised standards with qualified compliance support. For European products, assess whether the European Accessibility Act, national implementation, and the applicable edition of EN 301 549 cover the product and service. Do not infer legal compliance from a general statement that the product is “WCAG compliant.”

## 2. Accessibility requirements by capability

### 2.1 Perceivable information

- Provide text alternatives for meaningful images, icons, and non-text content.
- Keep decorative images out of the accessibility tree when appropriate.
- Provide captions for prerecorded video with meaningful audio and transcripts for audio content where appropriate.
- Provide audio description or equivalent access to important visual information when required by the task and applicable standard.
- Maintain sufficient contrast for text, controls, boundaries, and states.
- Do not communicate meaning through color, shape, position, or sound alone.
- Support text resizing, zoom, reflow, and spacing changes without loss of content or functionality.
- Respect forced-colors/high-contrast and user-selected appearance settings where supported.

### 2.2 Operable interaction

- Make essential functionality available by keyboard or an equivalent non-pointer interaction method.
- Provide visible, predictable focus and avoid keyboard traps.
- Keep focus order aligned with the logical task sequence.
- Ensure sticky headers, panels, dialogs, and overlays do not obscure focused content.
- Provide alternatives for dragging, path gestures, multipoint gestures, and swipe-only actions unless an applicable exception is met.
- Avoid interaction that requires precise timing or provide appropriate control and extensions where required.
- Do not make hover the only route to information or actions.
- Provide pause, stop, or control for relevant moving, auto-updating, or time-dependent content.

### 2.3 Understandable behavior

- Use consistent names, labels, navigation, and interaction patterns.
- Identify the purpose of form fields and provide instructions before errors occur.
- State requirements, units, formats, and consequences.
- Give specific error messages and practical recovery steps.
- Preserve user-entered data where feasible.
- Avoid unexpected context changes when users enter data or change a control.
- Make authentication and security processes accessible without unnecessary cognitive or motor barriers.

### 2.4 Robust semantics and assistive technology

- Prefer native semantic controls.
- Expose accessible name, role, state, value, relationships, and actions.
- Keep accessibility-tree semantics aligned with visible state.
- Ensure dynamic status changes are announced at an appropriate priority.
- Avoid duplicate, vague, or overly verbose announcements.
- Implement custom composite widgets using established platform patterns.
- Ensure custom controls remain operable using screen readers, switch access, voice control, and other supported technologies.

## 3. Pointer, touch, and target size

- For web content targeting WCAG 2.2 AA, satisfy Success Criterion 2.5.8 Target Size (Minimum): generally 24 × 24 CSS pixels, subject to the criterion's spacing and other exceptions.
- WCAG 2.2 AA also includes Success Criterion 2.5.7 Dragging Movements, which requires a single-pointer alternative to dragging unless an applicable exception applies.
- Android's current accessibility guidance recommends touch targets of at least 48 × 48 dp for interactive elements. This is a platform recommendation using Android density-independent units; it is not the same measurement as CSS pixels.
- For iOS, Windows, macOS, and Linux, follow current platform and toolkit guidance. Do not convert CSS pixels, points, dp, and physical pixels as if they were interchangeable.
- As a general usability target, use larger controls than the minimum where frequency, movement, environment, or user population warrants it.
- Ensure adjacent destructive and constructive actions have sufficient separation and clear labels.

## 4. Keyboard, focus, and input modality

- Every essential workflow must be completable without a mouse where the task permits.
- Focus must be visible and move in a predictable order.
- Focus must not disappear behind sticky regions or overlays.
- Modal surfaces must place focus appropriately, prevent unintended access behind the modal when truly modal, support dismissal where appropriate, and restore focus on close.
- Menus, tabs, trees, listboxes, grids, and toolbars must implement the platform-appropriate keyboard model.
- Provide an alternative to drag-and-drop and gesture-only operations.
- Do not reserve common OS/browser shortcuts for app commands without a compelling reason and clear documentation.
- Support keyboard, mouse, touch, trackpad, stylus, voice, and assistive technology as relevant to the product's platform profile.

## 5. Screen reader and semantic structure

### Web

- Use headings, landmarks, lists, tables, links, buttons, labels, and form semantics appropriately.
- Provide a skip link where repeated navigation exists.
- Use native HTML before ARIA.
- Follow WAI-ARIA Authoring Practices for custom composite widgets.
- Associate descriptions, instructions, and errors programmatically with fields.
- Announce important asynchronous results and route changes without creating announcement noise.

### Native applications

- Use the platform accessibility API and built-in controls where possible.
- Expose descriptive names, roles, values, and states.
- Ensure custom components expose actions beyond gestures, including swipe/drag alternatives.
- Provide meaningful pane/window titles when content areas change.
- Verify labels and navigation with the actual screen reader and OS versions supported.

## 6. Visual, cognitive, and motion access

- Use readable text sizes and line spacing; do not prevent user text scaling.
- Provide predictable navigation and stable layouts.
- Use plain language, specific control labels, and concise help.
- Break complex tasks into steps only when this improves understanding.
- Avoid requiring users to remember information across distant screens.
- Respect reduced-motion preferences; do not use motion as the sole status signal.
- Avoid flashing or rapidly alternating content that can trigger seizures or discomfort.
- Provide captions, transcripts, and visual alternatives to sound-based signals.
- Do not use color alone for selected, invalid, warning, or successful states.

## 7. Forms and error handling

- Give every input a visible label and accessible name.
- Identify required/optional state and expected format before submission.
- Use appropriate native input types and autofill.
- Place errors near their fields and provide a summary for long forms.
- Announce validation results appropriately.
- Preserve the user's data after failure.
- Do not rely on red borders alone to identify an invalid field.
- Ensure error summaries and links to invalid fields work with keyboard and assistive technology.
- Provide confirmation or undo proportional to risk; avoid unnecessary confirmation dialogs for low-risk actions.

## 8. Responsive, adaptive, and platform accessibility

- Accessibility must survive every supported viewport, window class, orientation, zoom level, text size, and density mode.
- When content reflows, visual order, reading order, and focus order must remain logical.
- Do not hide essential actions when navigation changes from sidebar to tab bar, drawer, or compact menu.
- Preserve focus and selection when panes appear, disappear, or move.
- Ensure touch targets remain appropriate in dense tablet and desktop layouts.
- Keep keyboard access available in touch-first apps and touch access usable in desktop apps that support touch.
- Ensure foldable and split-screen layouts do not create clipped or unreachable content.

## 9. Testing strategy

Use a combination of automated checks, manual inspection, and task-based testing with users. No single tool or test method establishes accessibility on its own.

### 9.1 Minimum test methods

| Method | What to verify |
|---|---|
| Keyboard-only | Complete critical tasks, navigate all controls, see focus, escape dialogs, recover from errors. |
| Screen reader | Names, roles, states, reading order, dynamic announcements, dialogs, and custom actions. |
| Zoom/text scaling | No clipped text, overlap, inaccessible controls, or loss of function. |
| High contrast/forced colors | Text, boundaries, focus, selected, and status states remain perceivable. |
| Touch/pointer | Targets, spacing, alternatives to dragging and complex gestures. |
| Voice/switch access | Controls are identifiable and actions are available. |
| Reduced motion | Animations and transitions are reduced or removed appropriately. |
| Captions/transcripts | Media information is available in alternatives. |
| Localisation/RTL | Reading order, mirroring, text expansion, and mixed-direction content work. |
| Real user tasks | Users with varied abilities can complete representative workflows. |

### 9.2 Platform test matrix

- Web: test supported browsers, browser zoom, keyboard, screen readers, mobile browser touch, and responsive reflow.
- Windows: test Narrator and supported screen readers, UI Automation semantics, keyboard, display scaling, and contrast themes.
- macOS/iOS: test VoiceOver, keyboard/Full Keyboard Access where supported, Dynamic Type, display settings, and platform accessibility controls.
- Android: test TalkBack, Switch Access, Voice Access where relevant, font/display scaling, and touch target sizes.
- Linux: test supported screen readers, accessibility bridge, keyboard navigation, text scaling, and high-contrast themes in declared desktop environments.

## 10. Accessibility release gates

A release must not pass solely because an automated scanner reports no errors.

- [ ] Applicable standards and jurisdictions are identified.
- [ ] Target conformance level and platform guidance are documented.
- [ ] Critical user journeys work with keyboard or equivalent supported input.
- [ ] Screen-reader semantics and announcements are tested.
- [ ] Focus visibility, order, restoration, and obstruction are tested.
- [ ] Text scaling, zoom, reflow, contrast, and reduced-motion behavior are tested.
- [ ] Pointer and touch target requirements are met or documented exceptions are justified.
- [ ] Dragging and gesture-based actions have suitable alternatives.
- [ ] Forms, validation, errors, and recovery are accessible.
- [ ] Media alternatives are provided where required.
- [ ] Responsive and adaptive layouts are checked with assistive technology.
- [ ] Realistic task testing has been completed.
- [ ] Remaining barriers are recorded with severity, affected users/tasks, owner, and remediation plan.

## 11. Authoritative references

- [W3C — WCAG 2.2](https://www.w3.org/TR/WCAG22/)
- [W3C WAI — Understanding WCAG 2.2](https://www.w3.org/WAI/WCAG22/Understanding/)
- [W3C WAI — ARIA Authoring Practices Guide](https://www.w3.org/WAI/ARIA/apg/)
- [W3C WAI — Keyboard interface practices](https://www.w3.org/WAI/ARIA/apg/practices/keyboard-interface/)
- [Android — Accessibility principles](https://developer.android.com/guide/topics/ui/accessibility/principles)
- [Android — Make apps more accessible](https://developer.android.com/guide/topics/ui/accessibility/apps)
- [Apple — Accessibility](https://developer.apple.com/accessibility/)
- [Microsoft — Accessibility overview for Windows apps](https://learn.microsoft.com/en-us/windows/apps/design/accessibility/accessibility-overview)
- [GNOME — Accessibility](https://developer.gnome.org/hig/guidelines/accessibility.html)

## 12. Relationship to other guides

- Universal UX principles and screen evaluation: `ui_ux_principles.md`.
- Web-specific semantics and responsive behavior: `web_app_design.md`.
- Desktop-specific native accessibility: `desktop_app_design.md`.
- Smartphone accessibility: `mobile_app_design.md`.
- Tablet and large-window accessibility: `tablet_app_design.md`.
- Shared component contracts and tokens: `design_system_standards.md`.