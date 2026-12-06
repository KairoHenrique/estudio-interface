---
name: ui-studio
description: >-
  Routes UI work in any project to the installed design skills and the default
  interface stack. Use when building, designing, redesigning, reviewing, or
  polishing a website, landing page, dashboard, component, slide deck, diagram,
  banner, animation, or design system, or when the user mentions Hallmark,
  Taste, Impeccable, UI/UX Pro Max, Stitch, Archify, shadcn, Tailwind, or
  Magic UI.
---

# UI studio

Pick one primary skill, read its `SKILL.md`, then implement. Do not run every design skill on the same task.

## Default stack

For a React or Next.js interface, add these to that project when the screen needs them. Do not install them globally and do not hardcode keys.

- Tailwind CSS for layout, spacing, and responsive styles
- shadcn/ui for components (it already sits on Radix)
- Lucide for icons
- Motion for animation
- Sonner for toasts
- dnd-kit for drag and drop
- Recharts for charts
- Magic UI for marketing effects on heroes and cards
- Floating UI only when Radix or shadcn does not already position the overlay
- Storybook when the task is a component catalog
- Playwright to open the real page and check layout and interaction

Penpot is the design app at https://design.penpot.app. It is not an npm dependency.

## Which skill to read

| Task | Skill |
|---|---|
| New page that must not look generated | `hallmark`, then `design-taste-frontend` |
| Palette, type, and product-specific UI rules | `ui-ux-pro-max` |
| shadcn, Tailwind, and component styling | `ui-styling` and `shadcn-ui` |
| Review or polish an existing screen | `impeccable` |
| Ranked interface report | `better-interface` |
| Motion, gestures, or "make it feel alive" | `ask-emil`, then the Emil skill it names |
| Type, color, spacing, shadows, copy, a11y | `better-typography`, `better-colors`, `better-ui`, `better-writing`, `better-accessibility` |
| Scroll-through 3D landing | `scroll-world` |
| HTML slides or a pitch deck | `frontend-slides` |
| Editorial diagram or chart as HTML/SVG | `diagram-design` |
| Architecture of this codebase | `archify` |
| Social or ad banner | `banner-design` |

`scroll-world` spends money on video generation. Confirm with the user before generating clips.

Stitch skills (`stitch-generate-design`, `stitch-loop`, `design-md`, and the other `stitch-*` skills) need `STITCH_API_KEY` in the environment and a `stitch` MCP server in `~/.cursor/mcp.json`. Do not invent a key. If the key is missing, say so and continue with the local skills.

Cloning a website is a separate project. Create it from https://github.com/JCodesMore/ai-website-cloner-template and use the `clone-website` skill inside that repo. Do not clone a third-party site into an unrelated project.
