# Desktop Application Design Guidelines

**Version:** 1.0  
**Updated:** 2026-12-17  
**Applies to:** Installed native and cross-platform desktop applications on Windows, macOS, and Linux

## 1. Purpose and relationship to the master guide

Desktop applications commonly support long sessions, precise pointer input, keyboard-heavy workflows, multiple documents, dense information, local files, and window management. They should not be treated as web pages placed inside a window or as enlarged phone interfaces.

Use this document with `ui_ux_principles.md`, `design_system_standards.md`, and `accessibility_standards.md`. Also consult the relevant operating-system human-interface guidance and native toolkit documentation.

## 2. Desktop interaction assumptions

Design for a mix of:

- Keyboard and shortcut-driven work.
- Mouse and trackpad precision.
- Touchscreen input where supported.
- Stylus and pen input where relevant.
- Screen readers, magnification, voice control, and other assistive technologies.
- Resizable windows, multiple displays, display scaling, and varied desktop environments.

Do not assume every desktop user has a large monitor, a mouse, or a permanently visible application window.

## 3. Window and workspace architecture

### 3.1 Main window

- Give the main window a clear identity and purpose.
- Use a coherent title, application icon, and document or workspace identity where applicable.
- Respect operating-system window controls, resizing, moving, minimising, maximising, snapping/tiling, and full-screen behavior.
- Support sensible minimum window dimensions, but avoid forcing a large fixed size without a task-based reason.
- At narrow window widths, collapse or reconfigure workspace regions while preserving the task's essential capabilities.
- Avoid placing critical controls or information in window regions that can be obscured by system UI or display cut-outs.

### 3.2 Multiple windows and documents

- Use separate windows when users need independent tasks, documents, comparisons, or persistent auxiliary tools.
- Keep window identity and ownership clear; avoid ambiguous duplicate windows.
- Restore window size, placement, open documents, and workspace state when safe and expected.
- Do not restore sensitive content in a way that bypasses authentication or exposes information to another user.
- Define behavior when a monitor is disconnected or a saved window position is outside the current desktop bounds.
- Ensure dialogs are associated with the correct parent window and do not become lost behind it.

### 3.3 Dockable and resizable workspaces

- Use panes and splitters for related work areas such as navigation, results, editor, preview, and details.
- Provide sensible pane minimums and prevent accidental collapse of essential content.
- Preserve splitter positions when useful, but provide a reset-to-default option.
- Distinguish docked, floating, tabbed, and auto-hidden panels visually and behaviorally.
- Make panel actions discoverable without requiring users to remember hidden gestures.
- Keep pane title, active state, close behavior, and context menu consistent.

### 3.4 Workspace persistence

Persist only useful and safe state, such as:

- Window geometry and monitor association.
- Panel layout and splitter positions.
- Open documents or recent workspaces.
- Column visibility, order, width, sorting, and density preferences.
- User-selected toolbars or workspace profiles.

Provide a dependable reset or restore-defaults mechanism. Do not persist transient focus, stale modal dialogs, invalid selections, or state that could cause data loss on relaunch.

## 4. Navigation and command surfaces

- Use menus, toolbars, navigation panes, tabs, breadcrumbs, and command palettes according to task complexity and platform conventions.
- Provide consistent command names and locations across screens.
- Keep high-frequency commands directly accessible; place infrequent or destructive commands in menus or contextual surfaces.
- Use context menus for object-specific actions, but never make them the only route to critical functionality.
- Provide a command palette when the application has enough commands to justify searchable keyboard access.
- Use tabs for peer documents or views, not for sequential wizard steps.
- Distinguish navigation commands from operations that modify data.
- Provide recent items and favorites when they meaningfully shorten repeated workflows.

## 5. Keyboard-first and expert workflows

- Define a predictable shortcut model and avoid conflicts with operating-system or common application shortcuts.
- Make shortcuts discoverable through menus, tooltips, command palettes, and help.
- Support access keys or mnemonic navigation where the platform expects them.
- Ensure every essential action has an accessible route without a mouse.
- Provide visible focus and logical focus order through menus, toolbars, panes, tabs, dialogs, tables, and editors.
- Support standard text editing, selection, clipboard, undo/redo, and navigation behavior.
- Use accelerators for frequent expert commands, but do not make shortcut knowledge a prerequisite for basic operation.
- Ensure shortcuts can be customised only when the product can maintain conflict detection, discoverability, and reset behavior.

## 6. Information density and professional workflows

- Match density to the task. Professional tools may legitimately show more controls and data than consumer mobile interfaces.
- Use tables, data grids, trees, inspectors, timelines, and multi-pane layouts when they improve comparison and control.
- Provide compact and comfortable density modes where useful.
- Keep column headers, units, selection, sorting, filtering, and row actions clear.
- Support keyboard selection, range selection, multi-selection, and bulk actions where appropriate.
- Preserve selection and scroll position when users navigate to an item and return.
- Provide previews and detail panels without forcing routine inspection into modal dialogs.
- Offer column chooser, column resize/reorder, frozen columns, and saved views when the workflow justifies them.
- Avoid indiscriminate visual decoration; dense interfaces require strong grouping, alignment, and typography.

## 7. Drag-and-drop, clipboard, and file workflows

- Support operating-system file dialogs and common file association behavior where appropriate.
- Explain supported file types, size limits, and destination before import/export.
- Show a clear drop target and preview before committing destructive or ambiguous file operations.
- Provide alternatives to drag-and-drop, including menus, keyboard commands, and move/copy actions.
- Make copy versus move behavior explicit.
- Support standard clipboard formats where appropriate and provide clear feedback for unsupported content.
- Warn before overwriting or replacing important data; preserve a recovery path when possible.
- Define behavior for interrupted transfers, locked files, permissions, disk-full errors, and partial success.

## 8. Dialogs, notifications, and background operations

- Use modal dialogs only for decisions that must block the current task.
- Use non-modal windows, inspectors, or side panels for auxiliary information.
- Keep dialog ownership, default action, cancel action, keyboard focus, and closing behavior consistent.
- Avoid opening many independent windows for simple transient messages.
- Use a notification center or task manager when background jobs can outlive the current view.
- Let users inspect, cancel, pause, resume, retry, or dismiss jobs when technically meaningful.
- Show operation progress, current item, elapsed/remaining context where reliable, and failure details.
- Do not fabricate percentage progress for operations whose completion cannot be measured.
- Ensure task completion and error notifications remain discoverable after a toast or transient notification disappears.

## 9. Desktop platform conventions

### 9.1 Windows

- Follow current Windows interaction conventions and native control behavior where applicable.
- Respect window snapping, system menus, keyboard conventions, display scaling, high-contrast themes, and UI Automation semantics.
- Use Fluent guidance where it is appropriate to the product and toolkit; do not assume that using a Fluent visual style alone guarantees a native-feeling application.
- Test with supported Windows versions, scaling factors, and input modes.

### 9.2 macOS

- Respect macOS menu-bar, window, toolbar, keyboard, trackpad, and system dialog conventions.
- Support standard macOS text editing, file selection, Services/share behavior where relevant, and accessibility APIs.
- Respect appearance, text-size, reduced-motion, and window-management features.
- Avoid porting Windows menu placement or command behavior without considering macOS conventions.

### 9.3 Linux desktop environments

- Identify the supported desktop environments and toolkit expectations.
- Prefer native toolkit controls and accessibility bridges where feasible.
- Respect user themes, font scaling, high contrast, keyboard navigation, and screen-reader behavior.
- Avoid assuming one Linux desktop environment's conventions are universal across all distributions.
- Test packaging, file dialogs, portals, notifications, and window behavior in the supported environments.

### 9.4 Cross-platform products

- Share user goals, terminology, information architecture, and data semantics.
- Use platform-appropriate menus, navigation, shortcuts, dialogs, and controls.
- Document intentional platform differences and ensure equivalent task completion.
- Do not force identical pixel placement when operating-system conventions differ.

## 10. Accessibility and ergonomics

- Expose accurate accessible names, roles, states, values, and relationships using the operating system's accessibility APIs.
- Support keyboard operation, visible focus, screen readers, magnification, high contrast, and text/display scaling.
- Ensure custom-drawn controls expose equivalent semantics and actions.
- Avoid color-only status and selection cues.
- Ensure menus, trees, tabs, grids, and editors have predictable keyboard models.
- Support touch target sizing and spacing when the application supports touch.
- Respect reduced-motion and system appearance preferences.
- Test with real assistive technology on each supported operating system.

See `accessibility_standards.md` for the cross-platform test plan. Native accessibility behavior must be verified with the actual toolkit and supported OS versions.

## 11. Reliability, security, and local data UX

- Explain file access, permissions, network access, and privileged actions before they are needed.
- Use operating-system credential stores where available; do not store secrets in plain text.
- Provide clear save state, unsaved-change indicators, autosave status, and recovery options.
- Distinguish local changes from synchronised or server-confirmed changes.
- Handle crashes, interrupted writes, permission failures, locked files, disk-full conditions, and update restarts.
- Use safe atomic-write or transactional patterns for high-value user data where technically appropriate.
- Do not silently overwrite, discard, or merge user content.
- Provide export, backup, or recovery facilities when the product manages important user data.

## 12. Desktop application release checklist

- [ ] Window resizing, minimum dimensions, snapping/tiling, and multi-monitor behavior are tested.
- [ ] Window and workspace persistence restore safely and predictably.
- [ ] Menus, toolbars, tabs, panels, and command palette follow platform conventions.
- [ ] Essential actions are keyboard accessible and shortcuts are discoverable.
- [ ] Dense data remains readable and supports selection, sorting, filtering, and relevant bulk actions.
- [ ] Dialogs are correctly parented, focused, cancellable, and accessible.
- [ ] Drag-and-drop has non-drag alternatives.
- [ ] File, clipboard, import/export, and overwrite workflows explain consequences.
- [ ] Background tasks can be monitored and recovered from.
- [ ] Display scaling, high contrast, screen readers, and reduced motion are tested.
- [ ] Platform-specific behaviors are validated on each supported OS.
- [ ] Unsaved work, crashes, updates, and interrupted operations have recovery paths.

## 13. Authoritative references

- [Microsoft — Windows app design](https://learn.microsoft.com/en-us/windows/apps/design/)
- [Microsoft — Windows app UI overview](https://learn.microsoft.com/en-us/windows/apps/develop/user-interface)
- [Microsoft — Accessibility overview for Windows apps](https://learn.microsoft.com/en-us/windows/apps/design/accessibility/accessibility-overview)
- [Apple — Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/)
- [Apple — Windows](https://developer.apple.com/design/human-interface-guidelines/windows)
- [GNOME — Human Interface Guidelines](https://developer.gnome.org/hig/)
- [GNOME — Accessibility](https://developer.gnome.org/hig/guidelines/accessibility.html)

## 14. Relationship to other guides

- General interaction and screen design: `ui_ux_principles.md`.
- Shared visual and component contracts: `design_system_standards.md`.
- Cross-platform accessibility: `accessibility_standards.md`.
- Tablet apps that support desktop-like windowing: also apply `tablet_app_design.md`.
- Browser-based professional tools: apply `web_app_design.md`; use this guide only for desktop interaction patterns that remain appropriate in a browser.