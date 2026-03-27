# Godot Slides

A simple, BBCode-based presentation tool built with **Godot 4.6**.

## Features

- **Markdown-like Slide Creation**: Write your slides in a simple `slides.txt` file.
- **BBCode Support**: Full support for Godot's [BBCode](https://docs.godotengine.org/en/stable/tutorials/ui/bbcode_in_richtextlabel.html) (bold, italics, colors, font sizes, alignment, etc.).
- **High Resolution**: Default 1920×1080 resolution, borderless and fixed-size for clean presentations.
- **Customizable**: Global theme support (`slide_theme.tres`) and slide templates (`scenes/slide_template.tscn`).

## Getting Started

### Prerequisites

- [Godot 4.6](https://godotengine.org/) or newer.

### Running the Presentation

1.  Open the project in the Godot 4.6 editor.
2.  Press **F5** (or the Play button) to start the presentation.

Alternatively, run it from the command line:

```sh
godot --path .
```

## Usage

### Editing Slides

All presentation content is stored in `slides.txt`. 

- Use `---` on its own line to separate slides.
- Use BBCode for formatting:
  - `[b]Bold Text[/b]`
  - `[i]Italic Text[/i]`
  - `[center]Centered Text[/center]`
  - `[font_size=120]Large Heading[/font_size]`
  - `[ul]Bullet Points[/ul]`

Example `slides.txt`:

```bbcode
[center][font_size=120][b]My Presentation[/b][/font_size]
[font_size=64]by Author Name[/font_size][/center]

---

[font_size=96][b]Key Points[/b][/font_size]

[ul]
Point 1
Point 2
Point 3
[/ul]
```

### Keyboard Navigation

| Key | Action |
|-----|--------|
| **Right / Enter / Space** | Next slide |
| **Left** | Previous slide |
| **Home** | Jump to first slide |
| **End** | Jump to last slide |
| **Escape** | Quit application |

## Architecture

- **`main.gd`**: The brain of the app. It reads `slides.txt`, splits it into blocks, instantiates templates, and manages slide visibility and navigation.
- **`scenes/slide_template.tscn`**: A UI scene containing a `MarginContainer` and a `RichTextLabel` (named `DefaultSlot`). This template defines the layout for every slide.
- **`slide_theme.tres`**: A global theme that sets default font sizes (64px) for all text variants to ensure readability on large screens.

## Customization

- **Change Styling**: Edit `slide_theme.tres` to adjust global fonts, colors, or sizes.
- **Change Layout**: Modify `scenes/slide_template.tscn` to change margins, background colors, or add persistent elements (like a logo).
- **Advanced Templates**: If you need different layouts for different slides, you can modify `main.gd` to detect special markers in `slides.txt` and instantiate different templates accordingly.
