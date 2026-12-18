# Smartphone Application Design Guidelines

**Version:** 1.0  
**Updated:** 2026-12-17  
**Applies to:** iOS and Android applications designed primarily for phone-sized windows and handheld use

## 1. Purpose and relationship to the master guide

This document defines smartphone-specific interaction and layout guidance. It assumes a handheld context with touch as a primary input, variable attention, frequent interruptions, and limited screen space. It does not imply that phones are touch-only: keyboard, voice, switch access, assistive technology, stylus, and external pointing devices may also be used.

Use this guide with `ui_ux_principles.md`, `design_system_standards.md`, and `accessibility_standards.md`. Use `tablet_app_design.md` whenever the application runs in tablet, foldable, or expanded-window configurations.

## 2. Design for handheld context

- Assume users may be standing, walking, commuting, outdoors, in poor lighting, or using the device briefly between other tasks.
- Make the current task and next step easy to understand without long orientation.
- Keep the most frequent and important actions reachable and visually clear.
- Avoid requiring users to remember information from a previous screen when it can be shown at the point of use.
- Preserve task state when the user switches apps, receives a call, locks the device, rotates the screen, or returns after a delay.
- Do not assume one-handed use is universal, but make common actions reasonably reachable where practical.

## 3. Touch ergonomics and input

- Use touch targets that are large enough and sufficiently separated. Follow current native platform recommendations; Android's current guidance recommends at least 48 × 48 dp for interactive touch targets.
- Do not place destructive actions immediately adjacent to frequent positive actions without adequate separation and clear differentiation.
- Provide pressed, selected, disabled, loading, and focus/keyboard states where relevant.
- Do not require hover.
- Use gestures as accelerators, not as the only way to access essential actions.
- Provide visible alternatives to swipe-only, drag-only, or multi-finger-only functionality.
- Avoid gesture conflicts with system navigation, edge gestures, keyboard dismissal, and accessibility services.
- Support external keyboard and pointing-device input when the product's audience or platform expects it.
- Respect text selection, system copy/paste, autofill, and platform text-editing behavior.

## 4. Smartphone navigation

- Limit persistent top-level navigation to a small number of genuinely distinct destinations.
- Use platform-appropriate tab bars, bottom navigation, navigation bars, or drawers; do not combine multiple navigation systems without a clear hierarchy.
- Keep the current destination and navigation state understandable.
- Use a back action that respects the platform's navigation expectations and the user's actual history.
- Do not overload the back action with hidden side effects such as discarding user input without warning.
- Use a clear navigation title and contextual actions in the top app bar where appropriate.
- Put task-local actions near the content they affect.
- Do not hide essential actions behind long-press or undocumented gestures.

## 5. Layout, safe areas, and orientation

- Respect system bars, display cut-outs, rounded corners, home indicators, keyboard insets, and safe areas.
- Keep content scrollable when the keyboard appears; ensure focused fields and validation messages are not obscured.
- Use flexible layouts that tolerate narrow widths, text scaling, and localization.
- Design portrait first when it is the dominant use case, but test landscape if the app allows rotation or media/productivity tasks benefit from it.
- Do not lock orientation merely to simplify layout unless the task or platform use case justifies it.
- Avoid placing primary controls in areas that are difficult to reach or are routinely obscured by system gestures.
- Do not assume a fixed device pixel size; use density-independent layout units and platform layout systems.

## 6. Forms and data entry

- Minimise typing, especially for repetitive or structured data.
- Use appropriate keyboard types, autofill, password managers, pickers, and system input facilities.
- Keep labels visible when fields contain values; placeholders alone are insufficient.
- Group long forms into meaningful steps only when it reduces complexity; preserve entered data across steps and interruptions.
- Use sensible defaults but do not preselect consequential or privacy-sensitive options without informed user choice.
- Support paste, password managers, and platform text selection.
- Keep validation errors close to the fields and move focus only when appropriate.
- Preserve drafts after app backgrounding, process termination, network errors, or navigation where feasible.

## 7. Permissions, privacy, and platform capabilities

- Request permissions just in time, when the user invokes a feature that needs them.
- Explain why the capability is needed before triggering the system permission prompt.
- Request the minimum permission scope necessary and support denial or later revocation.
- Provide graceful alternatives when camera, location, microphone, contacts, photos, Bluetooth, or notifications are unavailable.
- Use biometric authentication through platform APIs; do not collect or store biometric data yourself.
- Avoid requesting broad photo-library, location, or contact access when a narrower system picker or one-time access is sufficient.
- Be transparent about background location, microphone, camera, tracking, and notification behavior.
- Do not treat permission denial as a broken app state when the core task can still proceed in a reduced mode.

## 8. App lifecycle and interruptions

Explicitly design behavior for:

- App switching and returning.
- Incoming calls, alarms, notifications, and system overlays.
- Screen lock and device sleep.
- Low memory and operating-system process termination.
- Rotation and window resizing.
- Network changes and loss of connectivity.
- Authentication expiry.
- Interrupted uploads, downloads, edits, and transactions.

Requirements:

- Save drafts and important progress incrementally.
- Make the current save/sync state visible when it matters.
- Do not assume the app will receive a final callback before it is terminated.
- Use background execution only for supported, user-benefiting tasks and follow OS restrictions.
- Avoid unexpected full-screen interruptions.
- Restore the user to the most useful safe point, not necessarily the exact transient UI state.

## 9. Notifications and time-sensitive interactions

- Ask for notification permission in context and explain the value.
- Make notification categories and preferences understandable.
- Keep notifications concise, actionable, and privacy-conscious on lock screens.
- Deep-link to the relevant in-app context without losing authentication or task state.
- Avoid sending notifications for events that do not merit interrupting the user.
- Provide quiet hours or frequency controls where the product sends recurring notifications.
- Do not use notifications as a substitute for in-app history or task status.

## 10. Connectivity and offline behavior

- Identify which tasks genuinely work offline, which are queued, and which require the network.
- Show when data is stale or a change is pending synchronisation.
- Avoid silently discarding offline edits or overwriting newer server data.
- Explain retry behavior and provide manual retry when automatic retry is not appropriate.
- Use idempotent operations or duplicate-submission protection for transactions.
- Keep cached information privacy-safe, especially on shared or managed devices.
- Distinguish local completion from server-confirmed completion.

## 11. Media, camera, and device-specific interaction

- Request camera or microphone access only when needed and show clear recording/capture state.
- Provide accessible alternatives to camera-only workflows when feasible.
- Support captions, transcripts, pause/stop, and volume controls for relevant media.
- Make upload and download progress visible and cancellable when appropriate.
- Use haptics only when they provide meaningful feedback and respect system settings.
- Avoid assuming device hardware, sensors, or connectivity are always available.

## 12. Smartphone accessibility

- Follow the native iOS and Android accessibility APIs and test with platform screen readers and input services.
- Use semantic native controls where possible.
- Expose labels, roles, states, values, and custom actions.
- Ensure touch targets and spacing meet native guidance; Android currently recommends at least 48 × 48 dp.
- Support Dynamic Type or equivalent text scaling and system display preferences.
- Do not communicate status with color alone.
- Avoid gesture-only actions and expose alternatives to assistive technologies.
- Respect reduced motion, captions, audio descriptions, and system accessibility settings.
- Ensure keyboard and switch navigation work where supported.

## 13. Smartphone release checklist

- [ ] Core tasks can be completed comfortably with touch.
- [ ] Frequently used controls are reachable and separated from destructive actions.
- [ ] Navigation is clear, consistent with the OS, and supports expected Back behavior.
- [ ] Safe areas, system bars, keyboards, and cut-outs do not obscure content.
- [ ] Text scaling, localization, orientation, and narrow widths are tested.
- [ ] Gestures are not the only means of performing essential actions.
- [ ] Permissions are requested in context and denial is handled gracefully.
- [ ] App switching, termination, rotation, and network interruption preserve safe progress.
- [ ] Notifications are useful, user-controlled, and privacy-aware.
- [ ] Offline and synchronisation states are explicit where supported.
- [ ] Screen readers, switch access, voice access, and display settings are tested.
- [ ] Platform-specific iOS and Android behavior is reviewed separately.

## 14. Authoritative references

- [Apple — Designing for iOS](https://developer.apple.com/design/human-interface-guidelines/designing-for-ios)
- [Apple — Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/)
- [Android — Mobile design guides](https://developer.android.com/design/ui/mobile/guides)
- [Android — Make apps more accessible](https://developer.android.com/guide/topics/ui/accessibility/apps)
- [Android — Accessibility principles](https://developer.android.com/guide/topics/ui/accessibility/principles)
- [W3C — WCAG 2.2](https://www.w3.org/TR/WCAG22/)

## 15. Relationship to other guides

- Universal rules: `ui_ux_principles.md`.
- Tablet and foldable layouts: `tablet_app_design.md`.
- Shared tokens and components: `design_system_standards.md`.
- Accessibility requirements: `accessibility_standards.md`.
- Browser-based mobile experiences: also apply `web_app_design.md`.