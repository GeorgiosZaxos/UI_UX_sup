# Tablet, Foldable, and Large-Screen Application Design Guidelines

**Version:** 1.0  
**Updated:** 2026-12-17  
**Applies to:** iPadOS, Android tablets, foldables, large-screen mobile devices, and resizable application windows

## 1. Purpose and relationship to the master guide

A tablet is not simply a larger phone. Additional space can support persistent navigation, multiple content panes, richer editing, comparison, and sustained productivity. At the same time, a tablet may be held in portrait, used in a split-screen window, folded into a compact posture, or operated with a keyboard, trackpad, mouse, or stylus.

Use this guide with `ui_ux_principles.md`, `mobile_app_design.md` where compact phone-like configurations are supported, `desktop_app_design.md` where desktop-class windowing is supported, `design_system_standards.md`, and `accessibility_standards.md`.

## 2. Design for the available window, not the device label

- Base layout decisions on the current app window's usable width and height, not on a boolean `isTablet` device test.
- Recompute layout when the window is resized, rotated, split-screen allocation changes, or a foldable changes posture.
- Define compact, medium, expanded, and larger layout modes according to content requirements and platform APIs.
- Do not treat one set of breakpoints as universal across operating systems, toolkits, and products.
- Test narrow tablet windows as well as full-screen tablet layouts.
- Consider window height as well as width. A wide but short window may not have enough room for a multi-pane workflow.
- Preserve task state while changing layout modes; a resize must not reset selection, navigation, scroll position, or edits.

Android's window size classes are a useful example of adapting to the app's available window rather than identifying a physical device. Their breakpoints are Android guidance, not universal cross-platform constants. See the references at the end of this guide.

## 3. Adaptive information architecture

Use extra space to improve the task, not merely to enlarge controls.

Common adaptive patterns include:

- **List-detail:** show a list and selected item's detail side by side in wider windows; use navigation between them in compact windows.
- **Supporting pane:** keep filters, inspector details, outline, or contextual tools beside the primary content when there is sufficient space.
- **Feed or grid:** increase columns when cards remain readable and comparison improves.
- **Navigation rail/sidebar:** show persistent navigation in expanded layouts and a compact or bottom navigation pattern where appropriate in narrow layouts.
- **Editor with preview:** display both panes simultaneously where useful; stack or provide a switcher when space is constrained.

Rules:

- Do not add a pane simply because there is room. Each pane must support a clear task.
- Keep selection and context visible when moving between panes.
- Provide a clear narrow-layout path back from detail to list or primary content.
- Avoid excessive modal dialogs on tablets when an inline inspector or side panel can preserve context.
- Ensure pane order and reading order remain logical in all orientations and layouts.

## 4. Layout and content density

- Use readable maximum content widths; do not stretch paragraphs across the entire tablet display.
- Use additional width for related content, comparison, and context rather than unbounded line length.
- Increase information density only where it improves scanning and task performance.
- Maintain clear grouping, alignment, and whitespace between work areas.
- Avoid empty expanses that make controls and content feel disconnected.
- Reflow forms and toolbars based on the actual window dimensions.
- Provide compact and comfortable density where professional use justifies both.
- Ensure the keyboard, floating panels, and system overlays do not cover the current task.

## 5. Input modes and peripherals

Tablet users may combine touch, keyboard, trackpad, mouse, stylus, voice, and assistive technologies.

- Make every essential action available through more than one suitable input method when practical.
- Keep touch targets comfortable even when the interface also supports pointer precision.
- Provide hover and focus states for pointer and keyboard use, but never make hover essential.
- Support standard keyboard navigation, shortcuts, selection, clipboard, and text editing where relevant.
- Treat stylus as a distinct input where pressure, tilt, palm rejection, handwriting, or precision drawing matter.
- Provide clear feedback for selection, drag, drop, resize, and hover operations.
- Offer non-drag alternatives for rearranging or moving items.
- Avoid conflict between app gestures, system edge gestures, trackpad navigation, and stylus behavior.

## 6. Split-screen, multitasking, and windowing

- Reflow when the app is placed in split view, stage/windowed mode, or another multitasking configuration.
- Support multiple windows when they genuinely improve document comparison, independent tasks, or reference workflows and the platform supports them.
- Keep window titles and content identity distinct.
- Define how opening the same document twice behaves.
- Preserve independent scroll, selection, and editing state for separate windows where appropriate.
- Handle a window being resized below the preferred layout width without clipping or losing actions.
- Avoid assuming that the app always occupies the whole display.
- Support drag-and-drop between app windows or other apps where the OS and product workflow justify it.

## 7. Foldable devices and posture changes

- Treat fold posture as a layout input only when the platform exposes reliable posture or hinge information.
- Avoid placing essential controls or text across a physical hinge or fold gap.
- Where a device supports a tabletop or tent posture, consider whether a separate viewing/control region improves the use case; do not add a special layout without a user task that benefits from it.
- Support transitions between folded and unfolded configurations without losing work.
- Re-evaluate pane visibility, navigation, keyboard presence, and interaction targets as the usable window changes.
- Test both inner and outer displays where the product claims support for them.

## 8. Platform considerations

### 8.1 iPadOS

- Follow current iPadOS conventions for sidebars, tab bars, navigation split views, toolbars, keyboard shortcuts, pointer interactions, Apple Pencil, and multitasking.
- Do not simply enlarge an iPhone layout; use the larger display for persistent context and multi-pane work where beneficial.
- Support both touch and pointer/keyboard interactions when the app's use case warrants them.
- Test windowed/resizable app configurations where supported by the deployment target.

### 8.2 Android tablets and foldables

- Use current Android adaptive layout guidance and window size classes rather than fixed device-type detection.
- Consider canonical list-detail, supporting-pane, and feed/grid layouts.
- Re-evaluate layout when the app window changes class during runtime.
- Support large-screen input patterns and external peripherals where relevant.
- Consider fold/unfold and posture transitions on supported devices.

## 9. Tablet accessibility

- Maintain touch target size and spacing while adding density.
- Preserve a logical focus order across multiple panes.
- Ensure screen readers announce pane and window changes meaningfully.
- Support keyboard navigation and shortcut discoverability.
- Make drag, resize, and reorder actions accessible through alternatives.
- Ensure focus is not lost when panes appear, disappear, or move during resizing.
- Respect text scaling, zoom, contrast, reduced motion, and platform accessibility services.
- Do not rely on spatial relationships alone to communicate relationships between panes.

## 10. Tablet validation matrix

| Dimension | Cases |
|---|---|
| Window width | Compact, medium, expanded, and the product's maximum supported width. |
| Window height | Short landscape windows, standard landscape, portrait. |
| Posture | Folded, unfolded, tabletop/tent where supported. |
| Multitasking | Full-screen, split-screen, floating/windowed mode where supported. |
| Input | Touch, keyboard, trackpad, mouse, stylus, voice, assistive technology. |
| Display | Text scaling, display scaling, zoom, high contrast, reduced motion. |
| Lifecycle | Resize, rotate, fold/unfold, app switching, backgrounding, reconnection. |
| Content | Long translations, large tables, long lists, selected detail, empty and error states. |

## 11. Tablet and large-screen release checklist

- [ ] Layout follows actual available window size, not only device type.
- [ ] All supported window sizes and orientations have a deliberate layout.
- [ ] List-detail and supporting-pane patterns are used only when they improve the workflow.
- [ ] Selection, navigation, and scroll context survive window changes.
- [ ] Split-screen, windowed, and multi-window states are tested where supported.
- [ ] Fold/unfold transitions preserve the task and avoid hinge obstruction.
- [ ] Touch, keyboard, trackpad, mouse, and stylus workflows are considered.
- [ ] Dense layouts remain readable and controls remain appropriately sized.
- [ ] Assistive technologies retain logical order and clear pane announcements.
- [ ] Phone-size fallback behavior is tested when the app shares a mobile codebase.

## 12. Authoritative references

- [Apple — Designing for iPadOS](https://developer.apple.com/design/human-interface-guidelines/designing-for-ipados)
- [Apple — Multitasking](https://developer.apple.com/design/human-interface-guidelines/multitasking/)
- [Apple — Sidebars](https://developer.apple.com/design/human-interface-guidelines/sidebars)
- [Apple — Windows](https://developer.apple.com/design/human-interface-guidelines/windows)
- [Android — Adaptive apps](https://developer.android.com/develop/adaptive-apps)
- [Android — Use window size classes](https://developer.android.com/develop/adaptive-apps/guides/use-window-size-classes)
- [Android — Canonical layouts](https://developer.android.com/develop/adaptive-apps/guides/canonical-layouts)

## 13. Relationship to other guides

- Universal principles: `ui_ux_principles.md`.
- Smartphone-specific behavior: `mobile_app_design.md`.
- Desktop-class windowing: `desktop_app_design.md`.
- Shared component and token system: `design_system_standards.md`.
- Accessibility: `accessibility_standards.md`.
- Browser-based tablet applications: also apply `web_app_design.md`.