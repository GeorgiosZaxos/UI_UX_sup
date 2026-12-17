# Cross-Platform Design System Standards

**Version:** 1.0  
**Updated:** 2026-12-17  
**Applies to:** Design tokens, component libraries, interaction patterns, themes, and reusable UI standards across all supported platforms

## 1. Purpose

A design system is the shared language, visual foundation, interaction contract, component catalogue, and governance model that keeps an application coherent as it grows. It is not merely a set of styled components.

Use this document with `ui_ux_principles.md` and the relevant platform guide(s). Accessibility requirements are defined in `accessibility_standards.md`.

## 2. Design-system architecture

Organise the system into layers:

1. **Foundations:** color, typography, spacing, sizing, shape, elevation, motion, iconography, layout, and responsive/adaptive rules.
2. **Primitive tokens:** raw scale values and palette values.
3. **Semantic tokens:** names expressing design intent, such as `text-primary`, `surface-raised`, `border-subtle`, or `status-danger`.
4. **Component tokens:** narrowly scoped values for a component when semantic tokens cannot express the requirement.
5. **Primitives:** buttons, fields, labels, icons, separators, containers, and other base controls.
6. **Composite components:** tables, toolbars, navigation groups, dialogs, filters, editors, and other combinations.
7. **Patterns:** repeatable workflow solutions such as search, import, editing, review, confirmation, and bulk actions.
8. **Templates:** reusable page, screen, and workspace arrangements.
9. **Documentation and governance:** examples, ownership, change control, accessibility, testing, and deprecation.

## 3. Token standards

### 3.1 Naming

- Use stable, semantic names rather than screen-specific names or raw-value names.
- Separate platform-independent intent from platform-specific implementation values.
- Prefer predictable categories, for example `color.text.primary`, `space.3`, `type.body.medium`, `radius.control`, and `motion.duration.short`.
- Avoid names such as `blue-thing`, `left-padding-17`, or `dashboard-button-red` unless they identify an intentional primitive scale value.
- Document token meaning, intended use, theme behavior, and contrast constraints.

### 3.2 Token layers

Example:

```yaml
color:
  palette:
    neutral.0: "#ffffff"
    neutral.900: "#151515"
    blue.600: "#245fdb"
  semantic:
    text.primary: "{color.palette.neutral.900}"
    surface.default: "{color.palette.neutral.0}"
    action.primary: "{color.palette.blue.600}"
  component:
    button.primary.background: "{color.semantic.action.primary}"
```

This is illustrative notation, not a required file format. Use the team's chosen token format consistently.

### 3.3 Required token families

| Family | What to define |
|---|---|
| Color | Text, surfaces, borders, actions, focus, selection, status, overlays, charts. |
| Typography | Family, size, weight, line height, letter spacing, heading/body/code roles. |
| Spacing | Consistent spacing scale for gaps, padding, and layout rhythm. |
| Sizing | Control sizes, icon sizes, touch targets, minimum pane widths, content widths. |
| Shape | Corner radii, border widths, separators, outlines. |
| Elevation | Shadows, overlays, layering, focus/selection elevation where used. |
| Motion | Duration, easing, transition types, reduced-motion behavior. |
| Layout | Grids, content maxima, gutters, window classes, breakpoints, pane constraints. |
| Iconography | Icon family, sizing, stroke/fill, directionality, accessible naming. |
| Density | Comfortable/compact modes and the controls allowed to change. |

## 4. Semantic color and themes

- Define semantic roles rather than applying raw palette colors directly to components.
- Distinguish success, warning, error, information, selection, focus, and disabled states.
- Pair color with text, iconography, pattern, or shape; never rely on color alone.
- Validate text and non-text contrast in every supported theme and state.
- Define light, dark, high-contrast, and system-following behavior where supported.
- Ensure user-selected contrast and color preferences are not overridden by decorative brand styling.
- Design charts with palettes that remain distinguishable for users with color-vision differences.
- Avoid encoding status meanings differently on separate screens without a documented reason.

## 5. Typography and content tokens

- Define a readable type scale with roles for page titles, section headings, body, labels, metadata, code, and dense data.
- Support platform text scaling and user-selected font/display settings.
- Avoid fixed-height controls that clip expanded text.
- Define line length and line-height guidance for reading surfaces.
- Allow translated strings to expand; do not make components depend on one language's exact text width.
- Keep content hierarchy semantic; visual size alone must not replace heading structure or accessible labels.

## 6. Layout, spacing, and density

- Use a consistent spacing scale and shared alignment rules.
- Define page, panel, and content maximum widths where useful.
- Define breakpoints based on content failure points, not individual device model names.
- Define adaptive layout modes for compact, medium, expanded, or product-specific window categories.
- Ensure density changes do not remove information or make controls inaccessible.
- Provide a reset-to-defaults option for customisable layout and density preferences.
- Keep responsive and adaptive behavior in component specifications where the component itself changes behavior.

## 7. Component contract

Every reusable component must document:

1. Name, purpose, and user task.
2. Anatomy and content slots.
3. Variants and configuration options.
4. Supported states and state transitions.
5. Inputs, outputs, events, and side effects.
6. Keyboard, pointer, touch, stylus, and assistive-technology behavior as applicable.
7. Accessible name, role, state, value, and relationship requirements.
8. Focus behavior and keyboard model.
9. Responsive/adaptive and density behavior.
10. Validation, loading, error, empty, and disabled behavior as relevant.
11. Usage guidance and anti-patterns.
12. Test coverage, owner, version, and deprecation status.

A component is not complete if it only defines its default appearance.

## 8. Shared semantics versus platform variants

Share **meaning and task outcome**, not necessarily identical rendering.

- A navigation concept may be a sidebar on desktop, tab bar on a phone, and adaptive navigation rail/sidebar on a tablet.
- A date selection task may use a native picker on one platform and a different accessible picker on another.
- A command surface may use a menu bar on desktop and a contextual action menu on mobile.
- A modal task on desktop may become a full-screen flow on a phone when space and platform conventions require it.

Rules:

- Use platform-native controls where they provide expected behavior and accessibility.
- Create a custom cross-platform component only when there is a clear benefit and the team can implement equivalent semantics and interaction behavior.
- Document which visual and behavioral properties are shared and which vary by platform.
- Avoid making a native application look like a web application or vice versa merely to maximise superficial consistency.

## 9. Interaction and state standards

For interactive components, standardise naming and treatment for relevant states:

- Default/resting.
- Hover, when the input method supports hover.
- Focus-visible.
- Pressed/active.
- Selected/current.
- Expanded/collapsed.
- Checked/unchecked/mixed.
- Disabled versus read-only.
- Loading/busy.
- Validation error/warning/success.
- Dragging/drag target, where applicable.

Do not treat hover, focus, selected, and active as interchangeable. Document state precedence and behavior when states overlap.

## 10. Iconography and imagery

- Use a coherent icon family and consistent scale.
- Use familiar symbols for common actions; label ambiguous or high-impact icon buttons.
- Provide accessible names for icon-only controls.
- Do not use icons as the only indicator of destructive or irreversible consequences.
- Mirror directional icons only when their semantics are directional and the locale requires it.
- Define image aspect ratios, cropping, placeholders, and loading behavior for reusable media components.
- Avoid decorative imagery that competes with the user's task.

## 11. Motion and feedback

- Use motion to communicate relationships, state changes, or spatial continuity.
- Define duration and easing tokens; avoid arbitrary motion per component.
- Respect reduced-motion settings and provide non-motion equivalents.
- Do not block interaction with unnecessary animation.
- Avoid rapid flashing, parallax, or movement that causes discomfort or obscures content.
- Ensure progress feedback is truthful and does not fabricate percentages.

## 12. Component catalogue and documentation

Each component entry should include:

- Description and task supported.
- When to use and when not to use.
- Anatomy and available variants.
- State matrix and interaction contract.
- Responsive/adaptive examples.
- Accessibility behavior and test notes.
- Platform differences.
- Code/API usage and implementation status.
- Known limitations and migration notes.

Provide working examples, not just static screenshots. Examples should demonstrate keyboard, focus, validation, loading, empty, error, and responsive states where relevant.

## 13. Governance and lifecycle

- Assign owners for foundations, tokens, components, and patterns.
- Use explicit versioning and compatibility policy.
- Mark components as experimental, stable, deprecated, or removed.
- Publish migration instructions for breaking changes.
- Review accessibility and regression impact before changing shared components.
- Establish a contribution and exception process.
- Track usage and feedback to identify unused or confusing components.
- Record exceptions with rationale, platform scope, approver, and review date.
- Do not fork shared components casually; use a documented extension or platform adapter when differences are valid.

## 14. Design-system quality gates

- [ ] Tokens represent semantic intent and are centrally governed.
- [ ] Theme and state combinations have verified contrast.
- [ ] Components have documented purpose, variants, states, and interaction contracts.
- [ ] Components expose correct accessible semantics.
- [ ] Keyboard, pointer, touch, and assistive-technology behavior is tested where applicable.
- [ ] Platform variants preserve meaning while respecting native conventions.
- [ ] Responsive, adaptive, text-scaling, and localisation behavior is documented.
- [ ] Reduced-motion and high-contrast behavior is available where supported.
- [ ] Examples include non-default states and real interaction behavior.
- [ ] Owners, versioning, deprecation, and migration policy are defined.

## 15. Authoritative references

- [W3C — Design Tokens Community Group](https://www.w3.org/community/design-tokens/)
- [Material Design 3](https://m3.material.io/)
- [Apple — Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/)
- [Microsoft — Windows app design](https://learn.microsoft.com/en-us/windows/apps/design/)
- [GNOME — Human Interface Guidelines](https://developer.gnome.org/hig/)
- [W3C — WCAG 2.2](https://www.w3.org/TR/WCAG22/)

## 16. Relationship to other guides

- Universal principles and component selection: `ui_ux_principles.md`.
- Platform variants and usage: `web_app_design.md`, `desktop_app_design.md`, `mobile_app_design.md`, and `tablet_app_design.md`.
- Accessibility requirements and testing: `accessibility_standards.md`.