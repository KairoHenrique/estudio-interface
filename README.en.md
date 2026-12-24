<p align="center"><a href="README.md">🇧🇷 Português</a> · <b>🇺🇸 English</b> · <a href="README.es.md">🇪🇸 Español</a></p>

# Interface Studio

Index of what is installed in Cursor for designing and building interfaces. Applies across all projects. This file is the guide: when to use each tool and the prompt to ask in chat.

There are no API keys here. The Stitch key stays only on your machine: `%USERPROFILE%\.cursor\mcp.json` on Windows and `~/.cursor/mcp.json` on Linux. Both systems require Node.js 18 or newer.

## Reinstall

At the root of this repository.

Windows:

```powershell
powershell -ExecutionPolicy Bypass -File .\restore.ps1
```

Linux:

```bash
chmod +x ./restore.sh
./restore.sh
```

Both commands reinstall the 68 skills from the 11 repositories below, link the folders that Cursor reads, and copy the local `ui-studio` skill. Open a new chat afterward.

To pull the latest version of each repository, on Windows or Linux:

```bash
npx skills update -g
```

`catalog.json` stores the repository and commit of each skill, as it was on December 6, 2026. `stack.json` lists the libraries. `skills/ui-studio` is the local skill that picks the rest when you don't mention a name.

## How to prompt

Open the project, open a new chat, and write your request with the skill name. If you don't mention the name, `ui-studio` chooses. Naming it makes the result more accurate.

## When to use

| Situation | Use this |
|---|---|
| New page, website, or landing page | Hallmark and Taste. Hallmark chooses the look. Taste handles the layout, photography, and browser review. |
| Palette, fonts, and product rules | UI/UX Pro Max, before designing multiple screens. |
| Building buttons, forms, dashboard | Tailwind, shadcn/ui, Lucide, and Motion. The `ui-styling` skill comes with it. |
| The screen already exists and looks generic | Impeccable. For a prioritized report, Better Interface. |
| A single issue: text, color, shadow, keyboard focus | Better Typography, Better Colors, Better UI, Better Layout, Better Writing, or Better Accessibility. |
| Animation, gesture, something stuttering, or layout shift | Ask Emil. It points to the right motion skill. |
| Presentation or pitch deck | Frontend Slides. |
| Diagram of an idea | Diagram Design. |
| Diagram of this repository's code | Archify. For a pull request, Archify PR. |
| Social media banner or ad | Banner Design. |
| 3D landing page that follows scroll | Scroll World. Spends video credits. Confirm before generating. |
| Designing the screen in a visual studio | Google Stitch. Free, with a daily quota. |
| Copying the structure of an existing site | Separate project, AI Website Cloner. Do not run this inside another repository. |
| Visual prototype before coding | Penpot, at https://design.penpot.app |

## Ready-to-use prompts

Replace what is in brackets.

New page:

```text
Create the landing page for [brand] with hallmark and taste. The audience is [who]. The tone is [how it speaks]. The page needs to explain [what] and end with a [action] button.
```

Design system:

```text
Put together the palette, fonts, and rules for this interface with ui-ux-pro-max. The product is [type]. The mood is [calm, technical, editorial].
```

Build the screen:

```text
Build [the screen] with Tailwind, shadcn/ui, Lucide, and Motion. Follow the design system we just defined.
```

Review:

```text
Review this page with impeccable and apply the fixes.
```

```text
Write a report on this screen with better-interface, from the most severe issue to the least.
```

Targeted adjustment:

```text
Adjust the typography of this page with better-typography.
```

```text
Review contrast and color tokens with better-colors.
```

```text
Polish this screen with better-ui.
```

```text
Reorganize grouping and alignment with better-layout.
```

```text
Rewrite labels, errors, and empty states with better-writing.
```

```text
Fix focus, accessible names, and forms with better-accessibility.
```

Motion:

```text
Animate [the element] with ask-emil. I want the entrance to be short and interruptible.
```

| When | Skill |
|---|---|
| Animate a component from scratch | `animate` |
| Multiple elements entering together | `choreograph` |
| Drag, swipe, drawer, pull-to-refresh | `gestures` |
| Hover, press, and popover polish | `emil-design-eng` |
| Choppy animation | `animation-performance` |
| Content jumping when the page loads | `fix-layout-shift` |
| Too much animation | `remove-animations` |
| Where motion is still missing | `find-animation-opportunities` |
| Mobile site, touch, notch, input zoom | `mobile-native` |
| React Native or Expo app | `animate-expo` |
| Toast with Sonner | `ask-sonner` |
| Apple-style look and feel | `apple-design` |
| I don't know the name of the effect | `animation-vocabulary` |

Slides:

```text
Put together an [N]-slide presentation about [topic] with frontend-slides. The audience is [who].
```

Diagram of an idea:

```text
Draw the flow of [process] with diagram-design.
```

Code diagram:

```text
Explain the architecture of this repository with archify.
```

```text
Show what this pull request changed, with archify-pr.
```

Banner:

```text
Create a [platform] banner for [campaign] with banner-design.
```

3D landing page:

```text
Make a scroll-world landing page for [brand]. The scenes are [list]. Confirm the cost before generating the videos.
```

Dashboard with the default stack:

```text
Build the dashboard with the default stack. Charts with Recharts, notifications with Sonner, and at the end check the page with Playwright.
```

Stitch:

```text
Create a screen for [what] in Stitch. Once it looks good, bring the HTML into this project.
```

## The code stack

These libraries are added to the project when building the interface. Ask for "with the default stack".

| Library | When it comes in | Source |
|---|---|---|
| Tailwind CSS | Layout, spacing, color, and responsiveness | https://github.com/tailwindlabs/tailwindcss |
| shadcn/ui | Button, dialog, menu, form, and table. The code lives in the project | https://github.com/shadcn-ui/ui |
| Radix UI | Base of shadcn. Keyboard, focus, and dialog. Do not install on top if shadcn already covers the component | https://github.com/radix-ui/primitives |
| Lucide | Line icons | https://github.com/lucide-icons/lucide |
| Motion | Web animation | https://github.com/motiondivision/motion |
| Sonner | Quick notifications: saved, error, sending | https://github.com/emilkowalski/sonner |
| Magic UI | Glows, cards, and heroes for marketing sites | https://github.com/magicuidesign/magicui |
| Floating UI | Menus and tooltips that must stay inside the viewport when Radix does not position the overlay | https://github.com/floating-ui/floating-ui |
| dnd-kit | Drag to reorder a list or board | https://github.com/clauderic/dnd-kit |
| Recharts | Charts in dashboards | https://github.com/recharts/recharts |
| Storybook | View each component in isolation, across multiple states | https://github.com/storybookjs/storybook |
| Playwright | Open the browser and verify layout and clicks | https://github.com/microsoft/playwright |

Penpot is the app for designing the prototype before coding: https://design.penpot.app

## Where the skills come from

| Source | Skills |
|---|---|
| https://github.com/Nutlope/hallmark | `hallmark` |
| https://github.com/Leonxlnx/taste-skill | `design-taste-frontend` |
| https://github.com/nextlevelbuilder/ui-ux-pro-max-skill | `ui-ux-pro-max`, `ui-styling`, `design`, `design-system`, `brand`, `banner-design`, `slides` |
| https://github.com/pbakaus/impeccable | `impeccable` |
| https://github.com/jakubkrehel/skills | `better-interface`, `better-ui`, `better-motion`, `better-typography`, `better-colors`, `better-accessibility`, `better-layout`, `better-writing`, `build-design`, `explain-interface`, `interface-review`, `state-machine`, `variant`, `break`, `afk`, `upskill` |
| https://github.com/emilkowalski/skills | `ask-emil`, `animate`, `animate-expo`, `animation-performance`, `animation-vocabulary`, `apple-design`, `ask-sonner`, `break-ui`, `choreograph`, `emil-design-eng`, `find-animation-opportunities`, `fix-layout-shift`, `gestures`, `improve-animations`, `learn-taste`, `mobile-native`, `pick-ui-library`, `prototype`, `remove-animations`, `review-animations`, `write-swift` |
| https://github.com/zarazhangrui/frontend-slides | `frontend-slides` |
| https://github.com/cathrynlavery/diagram-design | `diagram-design` |
| https://github.com/tt-a1i/archify | `archify`, `archify-pr` |
| https://github.com/oso95/scroll-world | `scroll-world` |
| https://github.com/google-labs-code/stitch-skills | `stitch-generate-design`, `stitch-loop`, `design-md`, `stitch-extract-design-md`, `stitch-react-components`, and the other `stitch-*` skills |
| `skills/ui-studio` in this repository | `ui-studio` |

Other skills that already come with these repositories:

| Ask for | When |
|---|---|
| `variant` / `prototype` | See multiple versions of a component and pick one. |
| `break-ui` / `break` | Stress-test the screen with long names, empty fields, huge numbers, and emoji. |
| `state-machine` | See every state of a component on a single page. |
| `build-design` | Build the interface from a Figma file or an image. |
| `explain-interface` | Explain how a site or effect was built, from a URL or screenshot. |
| `interface-review` | Review what a branch or pull request broke in the interface. |
| `pick-ui-library` | Choose the right library for toasts, charts, drag, or menus. |
| `learn-taste` | Turn a correction you made into a rule for the next job. |
| `brand` / `design-system` | Brand voice, tokens, and component specifications. |
| `shadcn-ui` | Install and customize shadcn components. |

## Google Stitch

Stitch generates the screen in a visual studio and returns HTML. The account is free, with a credit balance that resets every day. Generating or editing a screen spends credits. Listing projects and downloading HTML does not.

To connect on another machine, create the key at https://stitch.withgoogle.com (Settings, API Keys). The key starts with `AQ`. Put it in Cursor's `mcp.json` (`%USERPROFILE%\.cursor\mcp.json` on Windows, `~/.cursor/mcp.json` on Linux), using the format in `stitch.mcp.example.json`, and refresh MCP in Cursor.

## Clone a website

Request a new project from https://github.com/JCodesMore/ai-website-cloner-template. Inside it:

```text
/clone-website https://o-site.com
```

The agent needs the browser enabled.

## Caution

Skills run with the same permissions as the agent. Hallmark can download external images and register a review hook. Scroll World spends video credits. Stitch spends your free daily balance when generating a screen.
