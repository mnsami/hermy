---
name: hermy
description: A dark developer-tool page that proves one claim, every change tied to an issue, a worktree and a PR, with a recorded run.
colors:
  ground: "#0D1117"
  raised: "#161B22"
  line: "#30363D"
  hair: "#21262D"
  ink: "#E6EDF3"
  muted: "#9DA7B3"
  crab: "#FF7A59"
  crab-hi: "#FF9276"
  shell: "#FFC857"
  navy: "#1B2A4A"
typography:
  display:
    fontFamily: "Bricolage Grotesque, ui-sans-serif, system-ui, -apple-system, Segoe UI, sans-serif"
    fontSize: "clamp(30px, 3.5vw, 46px)"
    fontWeight: 700
    lineHeight: 1.1
    letterSpacing: "-0.02em"
  title:
    fontFamily: "Bricolage Grotesque, ui-sans-serif, system-ui, sans-serif"
    fontSize: "20px"
    fontWeight: 650
    lineHeight: 1.25
    letterSpacing: "-0.01em"
  body:
    fontFamily: "Bricolage Grotesque, ui-sans-serif, system-ui, sans-serif"
    fontSize: "17px"
    fontWeight: 400
    lineHeight: 1.55
  label:
    fontFamily: "Bricolage Grotesque, ui-sans-serif, system-ui, sans-serif"
    fontSize: "14.5px"
    fontWeight: 500
    lineHeight: 1
  label-sm:
    fontFamily: "Bricolage Grotesque, ui-sans-serif, system-ui, sans-serif"
    fontSize: "13px"
    fontWeight: 500
    lineHeight: 1
  command:
    fontFamily: "ui-monospace, SFMono-Regular, Menlo, Consolas, Liberation Mono, monospace"
    fontSize: "14.5px"
    fontWeight: 400
    lineHeight: 1.85
rounded:
  sm: "4px"
  control: "6px"
  md: "8px"
  lg: "10px"
spacing:
  xs: "8px"
  sm: "12px"
  md: "18px"
  lg: "24px"
  xl: "30px"
  page-gutter: "clamp(20px, 4.5vw, 64px)"
components:
  button-copy:
    backgroundColor: "{colors.crab}"
    textColor: "{colors.ground}"
    rounded: "{rounded.md}"
    padding: "13px 22px"
  button-copy-hover:
    backgroundColor: "{colors.crab-hi}"
  button-copy-done:
    backgroundColor: "{colors.shell}"
  button-pause:
    textColor: "{colors.muted}"
    typography: "{typography.label-sm}"
    rounded: "{rounded.control}"
    padding: "7px 11px"
  button-pause-hover:
    textColor: "{colors.ink}"
  install-tab:
    textColor: "{colors.muted}"
    typography: "{typography.label}"
    padding: "11px 14px"
  install-tab-selected:
    backgroundColor: "{colors.raised}"
    textColor: "{colors.ink}"
  install-block:
    backgroundColor: "{colors.raised}"
    rounded: "{rounded.lg}"
  terminal-frame:
    backgroundColor: "{colors.navy}"
    rounded: "{rounded.lg}"
  fact-card:
    backgroundColor: "{colors.raised}"
    textColor: "{colors.muted}"
    rounded: "{rounded.lg}"
    padding: "22px 24px 24px"
---

# Design System: hermy

## Overview

**Creative North Star: "The Category Standard"**

A dark developer-tool page executed straight. The first screen proves the claim with a real recorded run, and everything else gets out of its way: near-black ground, raised panels held by hairlines, one warm accent for the single action that matters. There is no costume metaphor and no copy beyond the one-sentence claim in the headline.

The mascot (a hermit crab) supplies the only color beyond the neutrals: crab coral for the primary action and the prompt glyph, shell yellow for focus and small highlights, navy inside the demo frame. Density is moderate: a two-column hero, then a row of three short facts.

**Key Characteristics:**
- Dark, flat, hairline-bordered surfaces; depth by tone, not shadow (one exception, the demo frame).
- One self-hosted sans with character for text and headings; mono only for commands.
- Coral is the action color; it appears on the Copy button, the selected-tab underline, the `$` prompt glyph and text selection.

## Colors

A cool near-black ground with blue-grey neutrals, one coral accent and one yellow accent, both taken from the mascot.

### Primary
- **Crab Coral** (#FF7A59): the Copy install button, the selected-tab underline, the `$` prompt glyph, text selection background. Hover lifts it to **Crab Coral Light** (#FF9276).

### Secondary
- **Shell Yellow** (#FFC857): the keyboard focus ring, the skip link, and the Copy button's confirmed state.

### Tertiary
- **Demo Navy** (#1B2A4A): the ground of the terminal frame holding the recorded run, nowhere else.

### Neutral
- **Night Ground** (#0D1117): page background, tab strip, text on coral and yellow.
- **Raised Slate** (#161B22): install block, selected tab, terminal title bar, fact cards.
- **Border Slate** (#30363D): borders on every raised surface, the terminal-bar dots.
- **Hairline** (#21262D): nav and footer rules only.
- **Ink** (#E6EDF3): headings, commands, hovered links.
- **Muted Ink** (#9DA7B3): agents line, nav links, docs line, tabs at rest, card body, footer.

### Named Rules
**The One Action Rule.** Coral marks the install action and its prompt glyph; no other control takes it.
**The Tone-Not-Shadow Rule.** Surfaces separate by ground, raised and a #30363D hairline, not by shadow.

## Typography

**Display Font:** Bricolage Grotesque (self-hosted `fonts/bricolage-grotesque-latin.woff2`, variable weight 200 to 800, `font-display: swap`; fallback ui-sans-serif, system-ui)
**Body Font:** Bricolage Grotesque
**Label/Mono Font:** system mono stack (ui-monospace, SFMono-Regular, Menlo, Consolas), commands only

**Character:** A grotesque with some quirk at display size, tight and heavy, kept quiet at body size. The mono appears only where a visitor will copy text.

### Hierarchy
- **Display** (700, clamp(30px, 3.5vw, 46px), 1.1, -0.02em): the h1, which carries the whole claim as one sentence; balanced wrap.
- **Title** (650, 20px, 1.25, -0.01em): fact-card headings; the wordmark is 24px at 650.
- **Body** (400, 17px, 1.55): page text; agents line 16px (muted, capped at 36em), card text 16px, nav and docs line 15.5px (nav 15px at 720px and below), footer 14.5px.
- **Label** (500, 14.5px): install tabs; 13px for the Pause demo button.
- **Command** (mono 14.5px, 1.85): install lines and inline `code` (14px).

### Named Rules
**The Mono-For-Commands Rule.** Mono type is for text a visitor copies or runs; headings and prose stay in the sans.

## Layout

Content sits in a 1320px max-width container inside a fluid gutter (`clamp(20px, 4.5vw, 64px)`). The hero is a two-column grid: a left column up to 600px (mascot 96px, headline, agents line, install block, action row) and a fluid right column holding the demo frame, vertically centered. Below it, a three-column facts grid with 24px gaps. The nav is 68px tall, mascot and wordmark left, five text links right. Vertical rhythm uses 8, 12, 18, 24 and 30px steps between stacked elements.

Breakpoints: at 1000px the hero and facts collapse to one column (headline, install, demo, facts); at 720px the nav wraps onto its own rows (auto height, min 60px, links 15px with 10px vertical padding as touch targets), the mascot drops to 72px, tab padding tightens and install commands wrap at 13px; at 640px the demo swaps to its narrow recording.

## Elevation & Depth

Flat by default. Depth is tonal: ground, then raised (#161B22) with a 1px #30363D border. The one shadow is on the demo frame (`box-shadow: 0 30px 60px -20px rgba(0,0,0,.7)`), lifting the recorded run off the ground as the page's focal object.

### Named Rules
**The One Lift Rule.** Only the demo frame carries a shadow.

## Shapes

Soft but disciplined corners: 10px on containers (install block, terminal frame, fact cards), 8px on the Copy button and skip link, 7px on tab tops, 6px on the Pause demo button, 4px on focus outlines. Borders are 1px hairlines. The terminal title bar carries three 12px circles in border slate (decorative, no traffic-light colors).

## Components

### Buttons
- **Shape:** 8px radius.
- **Copy install (primary):** coral fill, ground-colored text, 600 weight 16px, padding 13px 22px.
- **Hover / Active:** lightens to #FF9276; pressed shifts 1px down. After copying, the fill becomes shell yellow and the label reads "Copied" for 2 seconds.
- **Focus:** 2px shell-yellow outline, 3px offset.
- **Pause demo (ghost):** no fill, muted 13px sans label at 500, 1px border-slate border, 6px radius, padding 7px 11px, pushed to the bar's right edge. Hover brightens the label to ink and the border to muted ink (150ms). It stays quiet so coral remains the one action. Shown only with JS and hidden under `prefers-reduced-motion`; it swaps the demo for a still and its label becomes "Play demo".

### Install tabs
Three tabs (Claude Code, Copilot CLI, Other agents) on a ground-colored strip inside the raised install block. At rest muted; selected is ink on raised with a 2px coral inset underline. Arrow keys move between tabs. Without JS all panels show stacked and the tabs and button hide.

### Terminal frame
A 10px-radius frame with a #161B22 title bar (three dots, mono label `/hermy:start 1`) over a navy ground holding the demo as a `<picture>`: the 860:608 GIF by default, a 455:725 narrow GIF at 640px and below, and a still PNG under `prefers-reduced-motion` (`demo-narrow-still.png`, 455:725, at 640px and below, `demo-still.png` above; reduced motion wins over width). The bar also holds the Pause demo ghost button at its right; paused swaps the GIF for the matching still. Rises in on load (600ms).

### Fact cards
Raised slate, 1px border slate, 10px radius, padding 22px 24px 24px; a 20px title over 16px muted text; three across.

### Navigation
68px bar, 1px hairline below. Wordmark 24px with the 34px mascot; links 15.5px muted, ink on hover (150ms color); at 720px and below 15px, wrapping under the wordmark.

## Do's and Don'ts

### Do:
- **Do** keep coral for the install action and the `$` glyph.
- **Do** separate surfaces with raised (#161B22) and a #30363D hairline at 8 to 10px radius.
- **Do** set commands in the mono stack and everything else in Bricolage Grotesque.
- **Do** honor `prefers-reduced-motion`: the entrance animation and smooth scroll turn off, transitions are removed and the demo shows its still frame and the Pause demo button is hidden.

### Don't:
- **Don't** add shadows to cards or controls; the demo frame is the only lift.
- **Don't** use navy outside the demo frame or yellow for anything but focus, skip link and confirmed state.
- **Don't** give Pause demo or any secondary control a fill or coral; ghost, muted, 1px border.
- **Don't** put mono in headings or prose.
