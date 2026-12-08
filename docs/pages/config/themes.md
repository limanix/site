---
description: How named and system themes color the LimaNix shell, tmux, editors and catalog tools.
---

# Themes

Choose a named theme in `[theme]` of `limanix.toml` to give `lmx`, the prompt,
tmux, the editor and other tools in the catalog a shared palette.

::: code-group

```toml [limanix.toml]
[theme]
name = "tokyo-night"
```

:::

Apply a change with `limanix update --config limanix.toml`; the VM restarts with
the new colors.

## Choose a theme

<PreviewGallery kind="themes" />

Each preview shows the VM's own tmux, Neovim, `eza -l` and `git diff` through
delta, using the named theme's default terminal colors and 16 ANSI colors. The
default `system` theme follows the colors of your terminal.

## How the tools take the colors

A named theme supplies 18 colors by role and a separate palette of 16 ANSI
colors for terminal output. Catalog tools use roles such as `selection` for
selected text, `red` for errors and `accent` for the active pane or current
window.

| Role | Draws |
| -- | -- |
| `background` | Main background |
| `background_dark`, `background_darker` | Panels and bars, such as a status line, and the deepest borders |
| `surface` | Raised parts: the current line, a menu, a message |
| `selection` | Selected text and items |
| `border` | Borders, separators and inactive outlines |
| `muted`, `subtle` | Comments and hints; secondary text and labels |
| `foreground` | Main text |
| `accent` | The theme's signature color: focus, the active item, highlights |
| `red`, `orange`, `yellow`, `green`, `cyan`, `blue`, `purple`, `pink` | Hues; red marks errors, yellow warnings, green success |

Neovim and the bundled AstroNvim setup load the theme's own editor colorscheme,
including its background. With truecolor enabled, new embedded terminal buffers
use the theme's 16 ANSI colors. See [Neovim](/modules/neovim#use) and
[AstroNvim](/modules/astronvim#personal-configuration).

tmux sets its pane defaults and ANSI palette. In a direct interactive
`limanix shell` session, the client sets the foreground and background when it
can read and restore both original values. It also sets the ANSI palette when it
can read and restore all 16 slots. The terminal gets its original RGB values
back when the session ends. If the terminal does not report its foreground or
background, the shell opens with its existing colors. Terminals that treat
restored RGB values as overrides, including Ghostty 1.4.0, may keep using those
values when you change the terminal profile later in the same tab.

The `lmx:k9s` module uses the palette as a fallback skin. See
[CLI tools](/modules/cli-tools#colors) for settings used by command-line tools.

## The system theme

With `system`, `limanix shell` leaves the terminal's default foreground,
background and ANSI palette in place. tmux panes use those terminal defaults.
Tools that use indexed colors follow the terminal palette. Some tools have their
own color settings.

| Tool | With `system` |
| -- | -- |
| AstroNvim | Catppuccin text colors on a transparent background: Latte on a light terminal background, Mocha on a dark one |
| Harlequin and Posting | The colors of `catppuccin-mocha` |
| K9s | K9s's usual skin settings |
| Neovim | Neovim's own colorscheme and embedded terminal settings |

## Your own settings

Use each tool's own [configuration options](/modules/) to customize its
appearance. For example, a Neovim `TermOpen` autocommand can override individual
ANSI slots in a terminal buffer. `NO_COLOR` or `TERM=dumb` turn the colors of
`lmx` off.

A new theme is added in the catalog; the
[catalog contract](https://github.com/limanix/modules/blob/main/catalog/README.md#colors-and-themes)
describes how.
