# Skill: Section 508 & Bootstrap Form Standards

## Accessibility & Labels
- Ensure all interactive elements have explicit `aria-label` attributes or linked `<label>` tags.
- Tab navigation must be logically ordered and keyboard navigable.
- Below every form input:
  - Add text "required - " for required fields.
  - Add text "optional - " for optional fields.

## Bootstrap & Icons
- Use Bootstrap (v4/v5) utility classes and grid system. No inline styles.
- Include Bootstrap client-side JavaScript validation handling for required fields.
- Use FontAwesome (prefer duotone) icons inside form input fields.