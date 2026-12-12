"""Build the nvarray Quick Help page from qh_data.csv."""

import csv
from html import escape
from html.parser import HTMLParser
from pathlib import Path

ROOT = Path(__file__).resolve().parent
HEADER = """<!DOCTYPE html>
<html>
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>nvarray Quick Help</title>
<style>
.item {
    margin: 5px 0;
}
.ahover {
    position: relative;
    cursor: pointer;
}
.popup {
    position: fixed;
    top: 5%;
    left: 50%;
    transform: translate(-50%, -50%);
    display: none;
    background-color: #f9f9f9;
    border: 1px solid #ccc;
    padding: 10px;
    z-index: 1;
    color: black;
    width: max-content;
    max-width: 100vw;
    box-sizing: border-box;
    padding: 10px;
    margin: auto;
}
.ahover:hover .popup {
    display: block;
}
.container {
    /* The widest heading word measured about 165px at the default font size. */
    column-width: 10.5rem;
    column-count: 7;
    column-gap: 10px;
    column-rule: 1px solid lightblue;
    overflow-wrap: anywhere;
}
code {
    white-space: pre-wrap;
    word-break: break-word;
    overflow-wrap: break-word;
    display: inline-block;
    background: #f4f4f4;
    padding: 2px 4px;
    border-radius: 4px;
    font-family: monospace;
}
pre {
    display: inline;
}
</style>
</head>
<body>
<h1>Quick Help</h1>
<div class="container">"""


class DocumentAnchors(HTMLParser):
    """Collect the anchor IDs in a reference page."""

    def __init__(self, page):
        super().__init__()
        self.ids = set()
        if page.is_file():
            self.feed(page.read_text(encoding="utf-8"))
            self.close()

    def handle_starttag(self, tag, attrs):
        self.ids.update(value for name, value in attrs if name == "id")


def read_sections(source):
    """Group CSV records by the category component of their qualified name."""
    sections = {}
    with source.open(encoding="utf-8", newline="") as stream:
        for name, kind, docstring in csv.reader(stream, strict=True):
            # Package and category modules are represented by headings.
            if kind == "module":
                continue
            parts = name.split(".")
            category = parts[1] if len(parts) > 2 else ""
            sections.setdefault(category, []).append((name, kind, docstring))
    return sections


def render_entry(name, kind, docstring, page, anchors):
    """Render a Quick Help item with a link to its reference page."""
    parts = name.split(".")
    label = parts[-1]
    if len(parts) > 2 and parts[-2] in {"random", "linalg"}:
        label = ".".join(parts[-2:])

    href = page
    if name in anchors:
        href += f"#{name}"
    elif kind == "method":
        # Namespace methods can be documented as direct category exports.
        alias = ".".join((*parts[:2], parts[-1]))
        if alias in anchors:
            href += f"#{alias}"

    lines = docstring.splitlines()
    summary = f"<br>{escape(lines[0])}" if lines else ""
    return (
        f'<p class="item"><a class="ahover" href="{escape(href)}">'
        f'{escape(label)}<span class="popup">'
        f"<code>{escape(label)}</code> ({escape(kind)}){summary}</span></a></p>"
    )


def print_qh():
    """Generate the Quick Help page."""
    sections = read_sections(ROOT / "qh_data.csv")
    docs = ROOT / "docs"
    with (docs / "qh.html").open("w", encoding="utf-8") as output:
        print(HEADER, file=output)
        print(
            '<a href="https://github.com/briansturgill/nvarray">nvarray on GitHub</a><br>',
            file=output,
        )
        print('<a href="index.html">nvarray documentation</a>', file=output)
        for category, entries in sorted(sections.items()):
            heading = category.replace("_", " ").title() if category else "nvarray"
            page = f"{category or 'index'}.html"
            anchors = DocumentAnchors(docs / page).ids
            print(f"<h2>{escape(heading)}</h2>", file=output)
            for entry in sorted(entries):
                print(render_entry(*entry, page, anchors), file=output)
        print("</div></body></html>", file=output)


if __name__ == "__main__":
    print_qh()
