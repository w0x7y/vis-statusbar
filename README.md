# vis-statusbar

active-window status bar control for [vis](https://github.com/martanne/vis): hide, blank, or restyle inactive splits' status bars as focus moves. works on stock and patched vis, with or without status line plugins like `vis-modal`.

- `hide` (default): hides inactive splits' status bars (`win.options.statusbar = false`), giving unfocused splits one extra visible line. falls back to `blank` on older vis builds without `options.statusbar`
- `blank`: clears inactive bars without hiding the row, so text never shifts by a line when switching splits
- `style`: applies a style to inactive and/or active bars (`dim` by default on inactive bars, preserving `vis-modal`'s pill colors and caps)
- keeps the last focused editor split active while a `:` or `/` prompt is open

### modes

**`hide`**

![hide mode: inactive split's status bar removed with an extra line of code visible](screenshots/hide.png)

**`blank`**

![blank mode: inactive split's status bar cleared without shifting line heights](screenshots/blank.png)

**`style`**

![style mode: inactive split's status bar dimmed while keeping pills intact](screenshots/style.png)

### install

with [vis-plug](https://github.com/erf/vis-plug) in `visrc.lua`:

```lua
plug.init({
  { "w0x7y/vis-statusbar", alias = "statusbar" },
}, true)
```

or clone directly:

```sh
git clone https://github.com/w0x7y/vis-statusbar ~/.config/vis/plugins/vis-statusbar
```

then in `visrc.lua`:

```lua
local statusbar = require("plugins/vis-statusbar")
```

### config

```lua
statusbar.mode = "hide"      -- "hide", "blank", or "style"
statusbar.inactive = "dim"   -- style for inactive bars in "style" mode (or e.g. "fore:#6b768c,back:#1d2026")
statusbar.active = nil       -- optional style override for the active bar in "style" mode
```

### layout

```text
init.lua      focus tracking and hide/blank/style handlers
screenshots/  mode screenshots for this README
LICENSE       mit
```

_license: [mit](./LICENSE)_
