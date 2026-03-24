# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

A Godot 4.6 presentation/slides application that renders BBCode-formatted slides loaded from a plain text file. Slides are separated by `---` in `slides.txt` and displayed full-screen at 1920×1080.

## Running the Project

Open in Godot 4.6 editor and press F5 (or use the editor's Play button). There is no CLI build command — the project must be run through the Godot editor or a Godot binary:

```sh
godot --path /home/bogay/workspace/godot-slides
```

## Architecture

- **`main.tscn` / `main.gd`** — Root scene. Reads `slides.txt`, splits on `---`, instantiates one `slide_template.tscn` per slide, and manages navigation. All navigation is input-driven (no UI buttons).
- **`scenes/slide_template.tscn`** — Reusable slide layout: full-screen `Control` → `MarginContainer` (80px padding) → `VBoxContainer` → `RichTextLabel` named **`DefaultSlot`**. `main.gd` finds `DefaultSlot` by name and sets its `.text` to the BBCode content.
- **`slides.txt`** — The sole content file. Each slide is a BBCode block separated by `---`. Edit this to change presentation content.
- **`slide_theme.tres`** — Global Godot `Theme` resource; sets base font size to 64px for all `RichTextLabel` variants. Applied project-wide via `project.godot`.

## Navigation (keyboard)

| Key | Action |
|-----|--------|
| Right / Enter / Space | Next slide |
| Left | Previous slide |
| Home | First slide |
| End | Last slide |
| Escape | Quit |

## Adding / Editing Slides

Edit `slides.txt`. Separate slides with `---` on its own line. Each block supports full Godot BBCode (`[b]`, `[i]`, `[color=...]`, `[font_size=...]`, `[center]`, etc.).

## Slide Template

If you need a custom layout for a slide (e.g., two-column, image), modify or extend `scenes/slide_template.tscn`. The `main.gd` loader searches for a child named `DefaultSlot` (a `RichTextLabel`) — keep that name to stay compatible with the loader, or update `load_slides()` accordingly.
