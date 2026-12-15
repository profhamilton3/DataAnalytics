"""Re-apply slideshow tags to the capstone notebook.

Colab drops per-cell slideshow metadata when it saves, so run this after each
Colab save (before presenting with Jupyter + RISE or `jupyter nbconvert --to slides`):

    python capstone/tools/add_slide_tags.py capstone/board_games_dataset.ipynb

Rules: the Colab badge is skipped; a markdown cell that starts with "# " or "## "
opens a new slide; any other markdown cell opens a subslide; a code cell
continues the slide of the markdown above it.
"""
import json
import sys


def slide_type(cell, index):
    src = "".join(cell.get("source", "")).lstrip()
    if index == 0 and "colab-badge" in src:
        return "skip"
    if cell["cell_type"] == "markdown":
        return "slide" if src.startswith(("# ", "## ")) else "subslide"
    return "-"


def main(path):
    with open(path, encoding="utf-8") as f:
        nb = json.load(f)
    for i, cell in enumerate(nb["cells"]):
        cell.setdefault("metadata", {})["slideshow"] = {"slide_type": slide_type(cell, i)}
    meta = nb.setdefault("metadata", {})
    meta["celltoolbar"] = "Slideshow"
    meta.setdefault("rise", {"scroll": True, "theme": "simple", "transition": "none"})
    with open(path, "w", encoding="utf-8") as f:
        json.dump(nb, f, indent=2, ensure_ascii=False)
        f.write("\n")
    print(f"Tagged {len(nb['cells'])} cells in {path}")


if __name__ == "__main__":
    main(sys.argv[1])
