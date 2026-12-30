#!/usr/bin/env python3
"""Each source in the Log has a color that is easy to read on the dark
background and can't be taken for a warning or an error."""
import colorsys, pathlib, re

SRC = (pathlib.Path(__file__).resolve().parents[2] / "Cyanide/LogTextView.m").read_text()
sources = SRC[SRC.index("UIColor *log_source_color("):SRC.index("UIColor *log_line_color(")]
colors = re.findall(r'\{ (?:"([^"]+)", *)?([\d.]+), ([\d.]+), ([\d.]+) \}', sources)
assert len(colors) > 35 and len({c[1:] for c in colors}) > 25

def luminance(rgb):
    r, g, b = (c / 12.92 if c <= .03928 else ((c + .055) / 1.055) ** 2.4 for c in rgb)
    return .2126 * r + .7152 * g + .0722 * b

for name, *rgb in colors:
    rgb = [float(c) for c in rgb]
    contrast = (luminance(rgb) + .05) / (luminance((.04, .05, .07)) + .05)
    hue, _, saturation = colorsys.rgb_to_hls(*rgb)
    assert contrast >= 6, (name, contrast)
    assert not ((hue < .13 or hue > .96) and saturation > .85), f"{name} looks like a warning or an error"
for level in ("OK", "Warning", "Error"):
    assert f"case LogLine{level}:" in SRC
print("PASS: Log colors")
