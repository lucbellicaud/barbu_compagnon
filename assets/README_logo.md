This folder contains a simple SVG logo for the app.

How to generate PNG icons (recommended tools):

- Using ImageMagick (installed separately):
  - Convert to 512x512: convert assets/logo.svg -resize 512x512 assets/icon-512.png
  - Convert to 192x192: convert assets/logo.svg -resize 192x192 assets/icon-192.png

- Using rsvg-convert (librsvg):
  - rsvg-convert -w 512 -h 512 -o assets/icon-512.png assets/logo.svg

Notes:
- Keep the SVG as the single source of truth. It is vectorial and scales without loss.
- When generating Android icons, follow Android guidelines for padding and safe area.
- If you want, I can generate Android/Mac/Windows icon sets for you and update the respective platform folders.
