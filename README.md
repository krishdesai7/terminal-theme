# Folio

My terminal and editor theme. Dark mode is "the show": Monokai Remastered on near-true black. Light mode is "the book": warm ink on paper, with the type doing the work. Everything follows macOS appearance.

`theme.toml` is the reference document: every colour, font role and decision, with reasons. Everything else is either generated from it or a copy of live config.

## What's here

| Path | What | Source of truth |
|---|---|---|
| `theme.toml` | the reference doc | this repo |
| `ghostty/Folio Dark`, `ghostty/Folio Light` | Ghostty themes | generated from `theme.toml` by `gen_ghostty.py` |
| `ghostty/config` | Ghostty config | `~/.config/ghostty/config` |
| `cursor/settings.folio.jsonc` | Cursor theme, colour and font settings | Cursor's `settings.json` |
| `starship/starship.toml` | prompt, with `folio_dark` / `folio_light` palettes | `~/.config/starship.toml` |
| `zsh/folio.zsh` | light/dark prompt switch + wildcard cursor accent | `$ZDOTDIR/shell.zsh` |
| `fonts/` | Monaspace Frankenstein (merged: Xenon / Krypton / Radon / Argon) | `~/Library/Fonts` |
| `preview.sh` | prints the palette, faces and sample output to eyeball a theme | this repo |

## Keeping the repo current

Live config is the source of truth. After tweaking any of it:

```sh
uv run --no-project sync.py         # copy live config into the repo
uv run --no-project gen_ghostty.py  # only if theme.toml colours changed
git commit -am "…"
```

## Setting up a new Mac

1. **Fonts.** Run `brew install --cask font-monaspace font-monaspace-nf`, then copy `fonts/*.ttf` to `~/Library/Fonts/`.
2. **Ghostty.** Copy `ghostty/config` to `~/.config/ghostty/config`. Then link the themes so regenerating updates them:
   ```sh
   mkdir -p ~/.config/ghostty/themes
   ln -sf "$PWD/ghostty/Folio Dark" "$PWD/ghostty/Folio Light" ~/.config/ghostty/themes/
   ```
3. **Starship.** Copy `starship/starship.toml` to `~/.config/starship.toml`.
4. **zsh.** Paste `zsh/folio.zsh` into `$ZDOTDIR/shell.zsh` right after `starship init`. It expects `XDG_CONFIG_HOME` and `STARSHIP_CACHE` to be set.
5. **Cursor.** Merge the entries of `cursor/settings.folio.jsonc` into `~/Library/Application Support/Cursor/User/settings.json`.

Check with `./preview.sh` in Ghostty, in both appearances.
