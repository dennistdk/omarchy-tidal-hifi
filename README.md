# TIDAL Hi-Fi follows the Omarchy theme

Makes [TIDAL Hi-Fi](https://github.com/Mastermindzh/tidal-hifi) (AUR
`tidal-hifi-bin`) take its colors from the current
[Omarchy](https://omarchy.org) theme, and change with it, live, whenever you
switch themes. Works with light themes as well as dark ones.

Tested with Omarchy 4.6.1 and TIDAL Hi-Fi 9.1.0.

## Install

    git clone https://github.com/dennistdk/omarchy-tidal-hifi.git ~/.local/share/omarchy-tidal-hifi
    ~/.local/share/omarchy-tidal-hifi/local/install

Then, once, in TIDAL Hi-Fi: Settings > Theming > pick **Omarchy**. From then on
it follows every theme switch.

`local/install` links the template and the sync script from the clone into
`~/.config/omarchy`, so keep the clone where it is; `git pull` updates take
effect on the next theme switch. It changes nothing under `/usr/share/omarchy`.

To remove it, pick another theme in TIDAL Hi-Fi first (or it falls back to no
theme), then run `local/uninstall`.

## How it works

1. `default/themed/tidal-hifi.css.tpl` — on every theme switch, Omarchy's
   `omarchy-theme-set-templates` fills in the `{{ … }}` tokens from the theme's
   `colors.toml` and writes `~/.local/state/omarchy/current/theme/tidal-hifi.css`.
   A theme can ship its own `tidal-hifi.css` instead, as with every template.
   (`local/install` puts it in `~/.config/omarchy/themed/`, where Omarchy looks
   for user templates.)
2. `bin/omarchy-theme-set-tidal-hifi` — copies that file to
   `~/.config/tidal-hifi/themes/Omarchy.css`, where TIDAL Hi-Fi lists user
   themes. It runs as an Omarchy `theme-set` hook, holds Omarchy's theme lock
   while it writes, replaces the file in one step, and skips a file with
   unresolved tokens. It does nothing when TIDAL Hi-Fi was never run (no
   `~/.config/tidal-hifi`). Same pattern as Omarchy's own
   `omarchy-theme-set-obsidian` and `omarchy-theme-set-t3code`.
3. TIDAL Hi-Fi watches the selected theme's file and re-applies it when it
   changes, without reloading the page (added in
   [tidal-hifi#1034](https://github.com/Mastermindzh/tidal-hifi/pull/1034),
   in 9.1.0). Older versions pick up the new colors at their next start.

### The template

The template is built by `dev/build-template` from TIDAL Hi-Fi's own Tokyo
Night theme. All 11 built-in themes share one stylesheet and differ only in 16
colors, so those 16 become tokens: palette colors for accents, and the
foreground mixed over the background (4–18%, 55%, 80%) for surfaces and text
levels, like the Omarchy shell's controls.

Light themes need more: Tidal's web app is dark-only, and its own text,
surfaces and frosted-glass layers come from two design systems ("market",
written as an inline style on `[data-market-theme]`, and "wave", on `:root`)
that the built-in themes never touch. `dev/omarchy-additions.css`, appended by
`dev/build-template`, maps their neutral colors onto the palette the same way.
Checked live on 6 light and 6 dark themes (Home page): no low-contrast text.

## Development

    dev/build-template    # rebuild the template after a tidal-hifi theme update
    dev/check-themes      # render for every installed theme, fail on unfilled tokens
                          #   --out DIR keeps the rendered CSS per theme

Tidal renames its web classes now and then, and TIDAL Hi-Fi fixes its built-in
themes to match; re-running `dev/build-template` after such a release carries
those fixes over.

## Upstream

The layout mirrors the Omarchy repo, so it can be offered to Omarchy as a
pull request with little change. Omarchy themes third-party apps mainly when
they are default apps (see the discussion on omacom/omarchy#719), so this is
kept as a standalone project first. If Omarchy wants it:

- `default/themed/tidal-hifi.css.tpl` → `default/themed/`
- `bin/omarchy-theme-set-tidal-hifi` → `bin/`, and add it to
  `other_theme_commands` in `bin/omarchy-theme-set`
- Ship only the generated `.tpl`; `dev/` and `local/` stay here.
- Optional, to make Omarchy the default: an `omarchy-install-…` script like
  `omarchy-install-editor-helix` that installs `tidal-hifi-bin` and seeds
  `~/.config/tidal-hifi/config.json` with `"theme": "user:Omarchy.css"` only
  when no config exists yet, so an existing choice is never touched.
- Follow the repo's `AGENTS.md`, run `./test/all`, and attach before/after
  screenshots.

## License

MIT; see [LICENSE](LICENSE). The template is derived from TIDAL Hi-Fi's Tokyo
Night theme, Copyright (c) 2019 Rick van Lieshout (Mastermindzh), MIT.
