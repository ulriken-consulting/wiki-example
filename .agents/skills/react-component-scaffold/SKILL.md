---
name: react-component-scaffold
description: Use when creating a new React/TypeScript component from scratch and you want it to follow this project's co-location and testing conventions (component + styles + test in one folder).
---

# React Component Scaffold

## When to Use

The user asks to create a new React component, page, or feature folder and there isn't an
existing one to copy from directly. Not for editing an existing component — just use normal edits
for that.

## Required Instruction Files

- `standards/react-typescript.md` (in the wiki)

## Checklist

- [ ] Folder name matches the component name (PascalCase).
- [ ] Props are typed with an explicit interface, no `any`.
- [ ] Loading/error/empty states are stubbed if the component will fetch data.
- [ ] A basic render test exists even before behavior is added.
- [ ] Exported from the nearest `index.ts` barrel file if the project uses that pattern (check
      first — don't introduce barrel files if the project doesn't already use them).

## Template

```text
src/components/ComponentName/
├── ComponentName.tsx
├── ComponentName.module.css
└── ComponentName.test.tsx
```

`ComponentName.tsx`:

```tsx
import styles from './ComponentName.module.css';

export interface ComponentNameProps {
  // TODO: define props
}

export function ComponentName(props: ComponentNameProps) {
  return <div className={styles.root}>{/* TODO */}</div>;
}
```

`ComponentName.test.tsx`:

```tsx
import { render, screen } from '@testing-library/react';
import { ComponentName } from './ComponentName';

test('renders', () => {
  render(<ComponentName />);
  // TODO: assert something meaningful, not just "it renders"
});
```

## Workflow

1. Confirm the component's responsibility in one sentence — if it needs "and" to describe it,
   consider splitting it before scaffolding.
2. Create the three files above (or match whatever pattern an existing, similar component in the
   same project already uses, if it differs from this default).
3. Fill in props and a minimal render.
4. Write a test that asserts real behavior, not just that it renders without throwing.
5. Run the project's existing test command to confirm the new test passes.

## Pitfalls

- Don't invent a new folder structure if the project already has an established one — match it.
- Don't skip the test "for now" — an empty scaffold with a real test is more valuable than a
  finished component with none.

## Resources

- `standards/react-typescript.md` in the wiki for style and testing conventions.
