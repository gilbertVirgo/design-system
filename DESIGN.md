# House style: the look

Every app I build looks like this. Taken from Stint (`~/productivity/DESIGN.md`), which is the reference: when this file
and Stint disagree, ask, then fix whichever is wrong.

**Feel:** a precise instrument. Swiss, quiet, boxy. Black and white with one big yellow thing.
**Pins:** light only. Native gestures, sheets, menus and pickers stay native.

Each app keeps its own `DESIGN.md` with three things only: what yellow means there, what its one large thing is, and its
words (see "One word per thing"). Everything else comes from here.

## Rules
1. **Yellow means live.** Something is happening right now: tracking, listening, recording, a set in progress. Each app
   names its one meaning in its own `DESIGN.md` and uses yellow for nothing else. App icons and share pictures are the
   brand moments and may use it as ground.
2. **One large thing per screen.** The number or state that matters (Stint's dial). Everything else is 13 to 26.
3. **Lines, no boxes.** No cards, shadows, gradients, pills or rounded corners. A 2 pt ink line opens a group; a 1 pt
   `line` separates rows. Space separates sections.
4. **Two columns.** A 92 pt label column and a content column. Rows, forms and the add field share it. Below 360 pt
   wide the label sits above the content.
5. **One word per thing.** Each app lists its nouns in its `DESIGN.md` and the screens never use a synonym.
6. **Write state in words.** Colour is never the only signal.

## Colour
| Token | Hex | Use |
|---|---|---|
| ink | `#1B1A12` | text, lines, primary controls |
| paper | `#FFFFFF` | ground |
| signal | `#F5CB00` | yellow: the live thing only |
| grey | `#E7E5DA` | quiet ground (paused, unreachable, input wells) |
| line | `#D5D2BD` | row separators |
| soft | `#5A5843` | second text colour; never on signal |
| error | `#B3261E` | errors and destructive actions |

No other colours. No raw hex outside the token file. Groups and categories are named, not coloured.

## Type
Archivo (OFL), bundled from `fonts/`. Weights 400, 600, 700; tabular figures everywhere. The large thing uses
`Archivo-Dial` (extra condensed, 700).
Steps: **13, 15, 17, 21, 26**, plus the large thing. Body 17. Scales with Dynamic Type (web: `rem`).
Sentence case. No uppercase labels.

## Space and controls
Space steps 4, 8, 12, 16, 24. Side margin 16. Touch target 44 (Mac 32).
Primary control: ink fill, paper text. Others: 2 pt ink outline. Corner radius 0, except system sheets.
Disabled: 0.4 opacity.

## If it can be pressed, it shows it
| What it does | How it looks |
|---|---|
| Does something (Add, Remove, Sign out) | underlined word, in its own colour |
| Offers a choice (menu, Yes/No, On/Off) | up and down chevrons after the value |
| Opens a screen or pane | right chevron |
| Goes back a screen | left chevron before the word Back, not underlined, top left |
| Shows or hides rows (Done 3) | down chevron, up when open |
| System controls (pickers, toggles, sheets, swipe and context menus, text fields) | as the system draws them |

A cue never goes where a value already has one. Cues are decoration: screen readers read the control, not them. Chevrons
are ink, never yellow.

## Speak key
The mic is the main way in (see `VOICE.md`). Phone: an ink key with a mic, centre of the tab bar or bottom dock, on every
main screen. Mac and web: the same key bottom-centre, plus a hold-to-talk shortcut. While listening it turns signal with
an ink mic, and the words show live above it with Cancel. The typing field sits beside or above it.

## Motion
State changes 120 ms ease-out. Nothing loops except the voice level. Reduce Motion: no transitions.
Never infinite CSS `transform`/`opacity` animations on elements that remount (Safari leaks layers); use SVG `<animate>`
for spinners and levels, dropped under reduced motion.

## Words
Plain English, short. No em dashes or middle-dot joins in copy. Times: finished `1h 42m`, `37m`; running `37:10`,
`1:02:10`; clock in the system's format.

## Never
Dark mode, coloured rails, pills or chips, cards, shadows, gradients, rounded corners, uppercase labels, a second accent,
icon-only buttons without a label for screen readers.
