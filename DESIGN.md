---
name: hermy
description: A dark developer-tool page that proves one claim, every change tied to an issue, a worktree and a PR, with a recorded run and a diagram of tracker and repository moving in step.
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
  diagram-label:
    fontFamily: "Bricolage Grotesque, ui-sans-serif, system-ui, sans-serif"
    fontSize: "15px"
    fontWeight: 600
  diagram-caption:
    fontFamily: "Bricolage Grotesque, ui-sans-serif, system-ui, sans-serif"
    fontSize: "12.5px"
    fontWeight: 400
  diagram-command:
    fontFamily: "ui-monospace, SFMono-Regular, Menlo, Consolas, Liberation Mono, monospace"
    fontSize: "12.5px"
    fontWeight: 400
rounded:
  control: "6px"
  md: "8px"
  lg: "10px"
  pill: "17px"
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
  flow-figure:
    backgroundColor: "{colors.raised}"
    rounded: "{rounded.lg}"
    padding: "clamp(16px, 2.5vw, 32px)"
  status-pill-active:
    backgroundColor: "{colors.crab}"
    textColor: "{colors.ground}"
    typography: "{typography.diagram-label}"
    rounded: "{rounded.pill}"
    height: "34px"
  status-pill:
    backgroundColor: "{colors.ground}"
    textColor: "{colors.ink}"
    typography: "{typography.diagram-label}"
    rounded: "{rounded.pill}"
    height: "34px"
  menu-button:
    textColor: "{colors.ink}"
    typography: "{typography.label}"
    rounded: "{rounded.md}"
    padding: "10px 13px"
  menu-panel:
    backgroundColor: "{colors.raised}"
    textColor: "{colors.ink}"
    padding: "4px clamp(20px, 4.5vw, 64px) 12px"
---

# Design System: hermy

## Overview

**Creative North Star: "The Category Standard"**

A dark developer-tool page executed straight. The first screen proves the claim with a real recorded run, and everything else gets out of its way: near-black ground, raised panels held by hairlines, one warm accent for the single action that matters. There is no costume metaphor and no copy beyond the one-sentence claim in the headline.

The mascot (a hermit crab) supplies the only color beyond the neutrals: crab coral for the primary action and the prompt glyph, shell yellow for focus and small highlights, navy inside the demo frame. Density is moderate: a two-column hero, a diagram of tracker and repository moving in step, then a row of three short facts.

**Key Characteristics:**
- Dark, flat, hairline-bordered surfaces; depth by tone, not shadow (one exception, the demo frame).
- One self-hosted sans with character for text and headings; mono only for commands.
- Coral is the action and the claimed-work color; it appears on the Copy button, the selected-tab underline, the `$` prompt glyph, text selection and, in the diagram, the In Progress pill, the issue's branch and its refused-edit warning.
- Shadows are rare: the demo frame, and the open mobile menu panel.

## Colors

A cool near-black ground with blue-grey neutrals, one coral accent and one yellow accent, both taken from the mascot.

### Primary
- **Crab Coral** (#FF7A59): the Copy install button, the selected-tab underline, the `$` prompt glyph, text selection background; in the diagram the In Progress pill, the branch line and its step rings, and the refused-edit cross and caption. Hover lifts it to **Crab Coral Light** (#FF9276).

### Secondary
- **Shell Yellow** (#FFC857): the keyboard focus ring, the skip link, and the Copy button's confirmed state; in the diagram the dashed leader lines, the hook bracket and its captions, the spinner and the moving dot.

### Tertiary
- **Demo Navy** (#1B2A4A): the ground of the terminal frame holding the recorded run, nowhere else.

### Neutral
- **Night Ground** (#0D1117): page background, tab strip, text on coral and yellow.
- **Raised Slate** (#161B22): install block, selected tab, terminal title bar, fact cards.
- **Border Slate** (#30363D): borders on every raised surface, the terminal-bar dots.
- **Hairline** (#21262D): the nav and footer rules, the diagram's lane boxes and the dividers between menu panel rows.
- **Ink** (#E6EDF3): headings, commands, hovered links.
- **Muted Ink** (#9DA7B3): agents line, nav links, docs line, tabs at rest, card body, footer, diagram captions and the tracker marks.

### Named Rules
**The One Action Rule.** Coral marks the install action and its prompt glyph; no other control takes it. In the diagram it also marks the claimed work (the In Progress pill, the branch) and the refusal; it is never a control fill elsewhere.
**The Tone-Not-Shadow Rule.** Surfaces separate by ground, raised and a #30363D hairline, not by shadow.

## Typography

**Display Font:** Bricolage Grotesque (self-hosted `fonts/bricolage-grotesque-latin.woff2`, variable weight 200 to 800, `font-display: swap`; fallback ui-sans-serif, system-ui)
**Body Font:** Bricolage Grotesque
**Label/Mono Font:** system mono stack (ui-monospace, SFMono-Regular, Menlo, Consolas), commands and the diagram's commands and paths

**Character:** A grotesque with some quirk at display size, tight and heavy, kept quiet at body size. The mono appears where a visitor will copy text, plus the diagram's few commands and paths.

### Hierarchy
- **Display** (700, clamp(30px, 3.5vw, 46px), 1.1, -0.02em): the h1, which carries the whole claim as one sentence; balanced wrap.
- **Title** (650, 20px, 1.25, -0.01em): fact-card headings; the wordmark is 24px at 650.
- **Body** (400, 17px, 1.55): page text; agents line 16px (muted, capped at 36em), card text 16px, nav and docs line 15.5px (nav 15px at 720px and below), footer 14.5px.
- **Label** (500, 14.5px): install tabs; 13px for the Pause motion button.
- **Command** (mono 14.5px, 1.85): install lines and inline `code` (14px).
- **Diagram label** (600, 15px) for node names, chips at 500 14px; **diagram caption** (Bricolage sans 12.5px, 400, muted, yellow for leader lines; the refusal warning 500 coral) for prose captions, and **diagram command** (mono 12.5px) for the commands and paths alone (`/hermy:start 42`, `/hermy:ship`, `.worktrees/42`). Reviewer note: 12.5px is small; the user accepted it as approved.
- Diagram text is real SVG text. The wide diagram's 1320-unit viewBox scales with its figure (about 0.94x at 1440px, about 0.7x at 1101px, where labels and captions shrink with it); the vertical one (278-unit viewBox, 278px max, its main line named `main`) replaces it at 1100px and below and draws 1:1 down to a 320px viewport.

### Named Rules
**The Mono-For-Commands Rule.** Mono type is for text a visitor copies or runs, and the diagram's commands and paths; headings, labels, captions and prose stay in the sans.

## Layout

Content sits in a 1320px max-width container inside a fluid gutter (`clamp(20px, 4.5vw, 64px)`). The hero is a two-column grid: a left column up to 600px (mascot 96px, headline, agents line, install block, action row) and a fluid right column holding the demo frame, vertically centered. Then the diagram section (`.flow`, same 1320px container): a 32px-max h2 and a muted subline capped at 38em over one raised figure holding a wide SVG (tracker lane above, repository lane below, a branch curve between). Below it, a three-column facts grid with 24px gaps. The nav is 68px tall, mascot and wordmark left, five text links right. Vertical rhythm uses 8, 12, 18, 24 and 30px steps between stacked elements. The body is a full-height flex column (`100dvh`) with `main` growing, so the footer sits at the viewport bottom on short pages.

Breakpoints: at 1000px the hero and facts collapse to one column (headline, install, demo, facts); at 1100px the wide diagram is replaced by a vertical one (278px max, drawn 1:1, centered, its main line named `main`, with the same content top to bottom), the figure then shrinks to the drawing plus its padding and 1px border (280px at 760px and below) and is centered, and at 760px its padding drops to 16px 0; at 720px with JS the nav links collapse behind a Menu button (60px bar; the links open as a full-width panel under the bar, 17px text with 15px vertical padding as tap targets) and without JS they wrap onto their own rows (15px, 10px padding), the mascot drops to 72px, tab padding tightens and install commands wrap at 13px; at 640px the demo swaps to its narrow recording.

## Elevation & Depth

Flat by default. Depth is tonal: ground, then raised (#161B22) with a 1px #30363D border. The demo frame has a shadow (`box-shadow: 0 30px 60px -20px rgba(0,0,0,.7)`), lifting the recorded run off the ground as the page's focal object. The open mobile menu panel has a second, tighter one (`0 24px 40px -24px rgba(0,0,0,.8)`) because it overlays content. The diagram figure is flat.

### Named Rules
**The One Lift Rule.** Only the demo frame and the open menu panel, the two things that sit above other content, carry a shadow.

## Shapes

Soft but disciplined corners: 10px on containers (install block, terminal frame, fact cards, diagram figure and its lane boxes), 8px on the Copy button, Menu button and skip link, 7px on tab tops, 6px on the Pause motion button, full pills (17px on 34px) for the diagram's status chips. The focus ring sets no radius of its own: `:focus-visible` sets an outline and offset, and current browsers draw the outline along the control's own border-radius, so the Copy button's ring is rounded. Borders are 1px hairlines. The terminal title bar carries three 12px circles in border slate (decorative, no traffic-light colors).

## Components

### Buttons
- **Shape:** 8px radius.
- **Copy install (primary):** coral fill, ground-colored text, 600 weight 16px, padding 13px 22px.
- **Hover / Active:** lightens to #FF9276; pressed shifts 1px down. After copying, the fill becomes shell yellow and the label reads "Copied" for 2 seconds.
- **Focus:** 2px shell-yellow outline, 3px offset, on every focusable element (`:focus-visible`); the ring sets no border-radius and follows the control's own.
- **Pause motion (ghost):** no fill, muted 13px sans label at 500, 1px border-slate border, 6px radius, padding 7px 11px, pushed to the bar's right edge. Hover brightens the label to ink and the border to muted ink (150ms). It stays quiet so coral remains the one action. Shown only with JS and hidden under `prefers-reduced-motion`; it pauses the demo (swapping the GIF for a still), the diagram's travelling dot and its review ring together, and its label toggles between "Pause motion" and "Play motion".

### Install tabs
Three tabs (Claude Code, Copilot CLI, Other agents) on a ground-colored strip inside the raised install block. At rest muted; selected is ink on raised with a 2px coral inset underline. Arrow keys move between tabs. Without JS all panels show stacked and the tabs and button hide.

### Terminal frame
A 10px-radius frame with a #161B22 title bar (three dots, mono label `/hermy:start <issue>`) over a navy ground holding the demo as a `<picture>`: the 860:608 GIF by default, a 455:725 narrow GIF at 640px and below, and a still PNG under `prefers-reduced-motion` (`demo-narrow-still.png`, 455:725, at 640px and below, `demo-still.png` above; reduced motion wins over width). The bar also holds the Pause motion ghost button at its right; paused swaps the GIF for the matching still and stills the diagram's dot and ring. Rises in on load (600ms).

### Diagram (tracker and repository)
One raised 10px figure with two lanes on a ground fill and hairline border: Tracker above, Repository below. Tracker lane: status pills Open, In Progress (coral fill, ground text), PR open, Closed (ground fill, border-slate outline, ink text) on a 3px border-slate line, with the GitHub, GitLab and Jira marks as 16px inline SVG in muted ink beside their names. Repository lane: `main` as a 3px border-slate line, the issue's branch as a 3px coral curve that leaves it and rejoins at merge, step rings (Worktree, Planned, Implemented, ...) in ground with a coral stroke, a solid yellow bracket over them naming the hook, yellow dashed leaders from the tracker to the repository (`/hermy:start 42`, `/hermy:ship`, merge), a yellow spinner on the review step and a yellow dot travelling the branch. A coral cross and caption mark the refused edit with no claimed issue. Labels 15px 600 sans; captions 12.5px sans; only the commands and paths (`/hermy:start 42`, `/hermy:ship`, `.worktrees/42`) in 12.5px mono. The lines draw in and nodes pop in when the section runs; reduced motion shows the finished diagram, with the spinner still and the dot hidden. At 1100px and below a vertical SVG of the same content replaces it: its hook band is captioned over two lines ("held to the claimed" / "worktree by a hook") and the Shipped link carries a mono `/hermy:ship` caption. Each SVG carries `role="img"` and an `aria-label` describing the whole flow.
**Provenance:** the GitHub, GitLab and Jira marks are inline SVG path data from Simple Icons (CC0), fetched from `https://cdn.jsdelivr.net/npm/simple-icons@latest/icons/<name>.svg` and filled with muted ink.

### Fact cards
Raised slate, 1px border slate, 10px radius, padding 22px 24px 24px; a 20px title over 16px muted text; three across.

### Navigation
68px bar, 1px hairline below. Wordmark 24px with the 34px mascot; links 15.5px muted, ink on hover (150ms color). At 720px and below without JS, links are 15px and wrap under the wordmark.

### Menu button and panel
With JS at 720px and below the links hide behind a Menu button: ghost, 15px 500 ink label with a three-line icon, 1px border-slate border (muted on hover), 8px radius, padding 10px 13px, `aria-expanded` and `aria-controls="navlinks"`. The lines morph into a cross over 280ms. Open, the links drop (220ms) as a full-width panel from the bar's bottom edge: raised ground, 1px border-slate bottom, links 17px in ink, each a full-width row with 15px vertical padding and a hairline between. Escape closes the open panel from anywhere on the page and returns focus to the button; a link, or a tap or click anywhere outside the panel and the button (pointerdown, so iOS too), closes it too. Reduced motion removes the transitions.

## Do's and Don'ts

### Do:
- **Do** keep coral for the install action and the `$` glyph.
- **Do** separate surfaces with raised (#161B22) and a #30363D hairline at 8 to 10px radius.
- **Do** set commands in the mono stack and everything else in Bricolage Grotesque.
- **Do** honor `prefers-reduced-motion`: the entrance animation and smooth scroll turn off, transitions are removed, the demo shows its still frame, the Pause motion button is hidden and the diagram is shown finished, the spinner still and the dot hidden.
- **Do** give each layout (wide, vertical at 1100px and below) its own viewBox, so the vertical diagram draws its text at full size and the wide one scales no smaller than about 0.7x.
- **Do** keep tap targets at the menu panel's full width and 15px padding.

### Don't:
- **Don't** add shadows to cards, controls or the diagram; only the demo frame and the open menu panel lift.
- **Don't** use navy outside the demo frame, or yellow for anything but focus, skip link, confirmed state and the diagram's leader lines, hook bracket and motion marks.
- **Don't** give Pause motion or any secondary control a fill or coral; ghost, muted, 1px border.
- **Don't** put mono in headings, prose or diagram captions; in the diagram it is for commands and paths alone.
- **Don't** give the focus ring a border-radius of its own.
