# Theme-owned design

Every theme owns `Composition.qml`. It declares its arrangement of typography, clock, artwork framing, and login controls. `common/CompactGreeter.qml` supplies a wallpaper and clock state; it has no card or layout. `common/LoginForm.qml` supplies accessible account, password, and sign-in controls without deciding where they belong on screen.

All 50 themes use their own composition at compact sizes. Cat Pond through Super Mario and the six latest themes also use their composition on desktop. Earlier desktop designs keep their established layouts. Separate desktop and compact instances preserve password clearing when crossing the breakpoint.

## Distinct compositions

| Theme | Visual structure |
| --- | --- |
| Cat Pond | Floating circular pond, with a curved form and concentric rim |
| Cosmic Gateway | Orbital clock on the left, separate access terminal on the right |
| Everest | Full-height expedition sidebar with large serif mountain title |
| Koi Pond | Inset garden frame with a separate ripple motif |
| Moonlit Rooftop | Large open clock, moon ring, and low right-side form |
| Neverness to Everness | Horizontal station ticket along the lower edge |
| Nissan Skyline | Low driver console with an independent clock |
| Ocean Jar | Rounded specimen vessel, lid, and centered account controls |
| Pink Bloom | Soft botanical label with an offset circular accent |
| Pirates of the Caribbean | Parchment manifest beside a compass motif |
| Pixel Gaming Room | Monitor frame and stand containing the login controls |
| Pixel Sakura City | Station sign with a horizontal header and square form |
| Pokeball | Red-and-white trainer panel divided by the central ball latch |
| Super Mario | Player selection menu, large stacked title, and question block |
| The Last of Us | Left-aligned field journal and a large serif title |
| Pixel Coffee | Right-side café receipt with a separate editorial heading |
| Pixel Night City | Stacked neon heading above a horizontal terminal |
| Pixel Rainy Room | Quiet left-side form and a restrained title |
| Pixel Skyscrapers | Wide low login strip beneath the open skyline |
| UwU | Serif fantasy title, orbital framing, and a right-side form |

The remaining compact compositions echo their desktop subjects: dashboard strips for cars, manga sidebars, a wanted poster, terminal panes, and comic panels. Geometry and placement distinguish the scenes independently of color.

## Palette and typography

Theme accents remain configured in `theme.conf`. Every entry point declares its utility and feedback palette. Each composition can choose its own readable paper, glass, or ink surface. Serif, monospace, and sans-serif system families avoid depending on proprietary fonts. Text and controls scale together, with a cap on desktop enlargement to preserve space for artwork.

## Review

Run `python3 scripts/check_qml.py --qt 6 --render build/unique-designs`. The gallery includes normal and authentication failure screenshots at five resolutions. Check control bounds, field readability, artwork cropping, and feedback placement. Screenshots use still thumbnails; animation and real authentication need an installed greeter review.

## Website previews

The twenty rebuilt desktop compositions generate SVG previews through `scripts/composition_preview.py` when `scripts/generate.py` runs. This keeps their geometry and typography connected to the native source. The earlier thirty themes retain their individual HTML previews. Every catalog entry must have a specific preview; the website tests reject missing entries. Native QML screenshots remain authoritative because browser and Qt font rendering differ.
