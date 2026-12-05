# React & TypeScript Guidelines

_Applies to: `**/*.ts`, `**/*.tsx`, `**/*.jsx`._ Baseline conventions for a React/TypeScript frontend. Adjust to match your team's actual setup
(this is a starting point, not a mandate) and delete anything that conflicts with an established
project convention.

## Project Conventions

- Prefer function components with hooks over class components.
- Co-locate a component, its styles, and its tests in one folder:
  `ComponentName/ComponentName.tsx`, `ComponentName.module.css`, `ComponentName.test.tsx`.
- Type props explicitly with an interface (`interface ComponentNameProps { ... }`); avoid `any`.
- Keep components focused — if a component needs more than ~150 lines or mixes clearly unrelated
  concerns, split it.
- Prefer composition (children, render props, custom hooks) over deep prop-drilling.

## State & Data

- Keep server state (data fetched from an API) and UI state (open/closed, selected tab) clearly
  separate. Don't put fetched data directly into component-local `useState` if more than one
  component needs it — lift it or use a data-fetching library's cache.
- Handle loading, error, and empty states explicitly for anything that fetches data. "It works on
  the happy path" is not done.

## Styling

- Pick one approach per project (CSS Modules, Tailwind, styled-components, etc.) and stay
  consistent — don't mix approaches within the same feature.

## Testing

- Test behavior, not implementation details. Prefer Testing Library-style queries (by role, by
  label text) over snapshot tests for interactive components.
- Every bug fix gets a regression test that would have failed before the fix.

## Common Pitfalls

- ❌ Fetching data directly inside a `useEffect` with no cleanup/abort handling for fast
  navigation away from the page.
- ❌ Using array index as a React `key` for lists that can reorder or filter.
- ❌ Swallowing errors in a `catch` block without surfacing them to the UI or a logger.
- ❌ Introducing a new state-management or data-fetching library without checking what the
  project already uses.
