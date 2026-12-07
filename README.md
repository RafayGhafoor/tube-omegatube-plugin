# Tube for OmegaTube

YouTube's own TV layout for [OmegaTube](https://github.com/IIyn/omegatube): a wall of large cards, three across and
a half, with the title on two lines, the channel, and the views under each one — on the page itself, with no box
behind the text. Focused, a card grows slightly and gains a hairline ring; the navigation is a black strip with a
light pill behind the current entry.

This is the interface the app's own `docs/plugins.md` describes as "Tube (with the `lines` card style)".

## Install

On the TV, open **Settings › Interface** and either choose **Tube** from the official plugins, or use **Add a plugin
by its address** with

```
https://github.com/RafayGhafoor/tube-omegatube-plugin/releases/latest/download/plugin.zip
```

Needs an OmegaTube version whose plugin SDK is 1.0 **and that supports the `lines` card style** (it is documented as
planned in SDK 1.0; `cards.json` here asks for it, and on a build without it the cards fall back to Omega's box).

## What it sets

| File | Why |
|---|---|
| `plugin.json` | id `io.github.rafayghafoor.tube`, SDK 1.0 |
| `strings.json` | the name and the description, in the five languages the app ships |
| `theme.json` | black page, `#f1f1f1` text, `#ff0000` accent, dark icons on a light focus |
| `cards.json` | `wall` (660 px, 36/24 type) and `wallSmall` (the player's suggestions), both `info: "lines"` |
| `rail.json` | `drawer`, 144 px closed / 420 px open, black panel, light pill on the focused entry |
| `home.json` | rows 700 px apart, 660 px cards with a 34 px gap, three grid columns |
| `images/preview.jpg` | the screenshot the Interface list shows |

Geometry follows the 1920×1080 design surface; the app scales it to the window.

## Sizes, for reference

A `lines` card is the 16:9 thumbnail plus `linesHeight`. The title is `linesTitleSize` with Tizen's 1.45 line
height, so two lines need about 2 × 1.45 × the size; 36 px needs 105 px, and with the two 24 px sub-lines and their
gaps the block comes to about 200 px. Too small a `linesHeight` and the second line is cut, not wrapped.

## Licence

MIT, like OmegaTube.
