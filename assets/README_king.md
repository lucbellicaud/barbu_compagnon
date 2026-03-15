This folder contains a minimal heart SVG: `king_of_heart.svg`.

Usage:
- Use it as a simple emblem or app icon center.
- To create PNGs, use ImageMagick or rsvg-convert.

ImageMagick example:

```bash
convert assets/king_of_heart.svg -resize 1024x1024 assets/king_of_heart-1024.png
convert assets/king_of_heart.svg -resize 512x512 assets/king_of_heart-512.png
```

rsvg-convert example:

```bash
rsvg-convert -w 1024 -h 1024 -o assets/king_of_heart-1024.png assets/king_of_heart.svg
```

If you want, I can generate Android and iOS icon sets from this SVG and place them directly in the platform folders. Which platforms should I target?
