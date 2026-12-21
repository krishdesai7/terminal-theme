"""Generate Ghostty theme files from theme.toml.

    uv run --no-project gen_ghostty.py            # Monokai Remastered as-is for dark
    uv run --no-project gen_ghostty.py --tweaks   # apply [dark.tweaks]
    uv run --no-project gen_ghostty.py --olive    # olive-charcoal dark background

Writes ghostty/Folio Dark and ghostty/Folio Light next to this script.
"""

import argparse
import tomllib
from pathlib import Path

ROOT = Path(__file__).parent
ANSI = ["black", "red", "green", "yellow", "blue", "magenta", "cyan", "white"]
SLOTS = ANSI + [f"bright_{c}" for c in ANSI]


def render(ansi: dict, base: dict) -> str:
    lines = [f"palette = {i}={ansi[name]}" for i, name in enumerate(SLOTS)]
    lines += [
        f"background = {base['background']}",
        f"foreground = {base['foreground']}",
        f"cursor-color = {base['cursor']}",
        f"cursor-text = {base['cursor_text']}",
        f"selection-background = {base['selection_background']}",
        f"selection-foreground = {base['selection_foreground']}",
    ]
    return "\n".join(lines) + "\n"


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--tweaks", action="store_true", help="apply [dark.tweaks]")
    ap.add_argument("--olive", action="store_true", help="use [dark.alt_olive] background")
    args = ap.parse_args()

    theme = tomllib.loads((ROOT / "theme.toml").read_text())
    name = theme["meta"]["name"]
    out = ROOT / "ghostty"
    out.mkdir(exist_ok=True)

    dark = theme["dark"]
    dark_ansi = dict(dark["ansi"]) | (dark["tweaks"] if args.tweaks else {})
    dark_base = dict(dark["base"])
    if args.olive:
        dark_base["background"] = dark["alt_olive"]["background"]

    light = theme["light"]
    files = {
        f"{name} Dark": render(dark_ansi, dark_base),
        f"{name} Light": render(light["ansi"], light["base"]),
    }
    for fname, text in files.items():
        (out / fname).write_text(text)
        print(f"wrote {out / fname}")


if __name__ == "__main__":
    main()
