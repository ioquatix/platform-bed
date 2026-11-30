# Platform Bed

A parametric OpenSCAD design for a low, modern wooden platform bed for an 1800 x 2000 futon, with a Japanese *koshi* (vertical lattice) headboard, four storage boxes that slide out on the carpet, and two free-standing side tables to match. It's built entirely from standard dressed timber: 200x25, 100x50, 100x100, 50x50 and 50x25, plus one sheet of 12 mm ply.

![Perspective](renders/perspective.png)

## Design

- **Floating deck:** the futon sits on a thin "picture frame" of 200x25 laid flat, with 50x25 slats inside it, flush with the top. The deck is 20 mm inside the futon at the sides and foot, so from the side you only see the futon, the 19 mm deck edge and shadow.
- **Hidden frame:** 100x50 bearers on edge under the board/slat joints and a spine down the middle, a 100x50 rim set back under each side, an apron across each end, and five 100x100 legs (four corners and a slotted centre leg under the spine).
- **Koshi headboard:** 29 vertical 50x25 slats at 62.8 mm centres on two rails, under a 100x50 cap with angled, overhanging ends (after the *kasagi* of a torii). It bolts to the head legs and comes off.
- **Storage:** four boxes made of the same 200x25, each on two full-depth 50x25 skids with glide tape. Two come out the sides, past the side tables, and two come out the foot.
- **Side tables:** free-standing, on 50x50 legs, with shelves at floor, deck and futon height, and a short run of the headboard's slats at the same centres, so the rhythm carries on across the gap.

| | Height (mm) |
|---|---|
| Clear under the frame | 350 |
| Deck top | 459 |
| Futon top | 609 |
| Headboard top | 1199 |

Overall, the bed with both side tables is about 2680 mm wide and 2045 mm long, from the back of the headboard to the end of the futon.

![Front](renders/front.png)

![Headboard and side table](renders/headboard-join.png)

![Storage boxes pulled out](renders/storage-open.png)

![Plan, without the headboard and tables](renders/plan.png)

## Usage

All dimensions and options live at the top of `source/bed.scad`, in Customizer groups (futon, timber sizes, base, headboard, storage boxes, side tables, display). Timber sizes are **dressed** sizes: measure what you buy and update them, and everything else follows.

| File | Renders |
|---|---|
| `source/bed.scad` | The whole bed, with every cut list. |
| `parts/base.scad` | The base: deck, slats, frame and legs, plus the storage boxes (`with_storage`). |
| `parts/headboard.scad` | The headboard. |
| `parts/table.scad` | One side table (the other is a mirror image). |

Each part module echoes its own cut list to the OpenSCAD console when it's rendered. `./render.sh` regenerates the pictures in `renders/`.

## Parts

### Base

![Base](renders/base.png)

![Base from underneath](renders/base-under.png)

| Material | Part | Qty | Length (mm) | Notes |
|---|---|---|---|---|
| 200x25 | Flat side boards | 2 | 1980 | Foot corners rounded, r50 |
| 200x25 | Flat head/foot boards | 2 | 1380 | |
| 50x25 | Deck slats | 20 | 1380 | 36.2 gaps, 78.2 centres |
| 100x50 | Side bearers + spine | 3 | 1857.5 | On edge |
| 100x50 | Side rims | 2 | 1902.5 | On edge |
| 100x50 | Foot apron | 1 | 1695 | |
| 100x50 | Head apron | 1 | 1425 | |
| 100x100 | Corner legs | 4 | 440 | |
| 100x100 | Centre leg | 1 | 440 | 45 x 90 slot in the top for the spine |

### Storage Boxes (make 4)

Each box is 700 x 638 x 209 mm outside and 662 x 600 x 178 mm inside, about 71 litres. Their fronts line up 8.5 mm inside the legs.

| Material | Part | Qty | Length (mm) | Notes |
|---|---|---|---|---|
| 200x25 | Front | 1 | 700 | |
| 200x25 | Sides | 2 | 619 | On edge |
| 200x25 | Back | 1 | 662 | On edge |
| 12 mm ply | Base | 1 | 661 x 599 | Four from one 2400 x 1200 sheet |
| 50x25 | Skids | 2 | 638 | Full depth, glide tape underneath |

### Headboard

![Headboard](renders/headboard.png)

The slats run from 609 to 1154 mm, and the cap tops out at 1199 mm, 740 mm above the deck.

| Material | Part | Qty | Length (mm) | Notes |
|---|---|---|---|---|
| 100x50 | Posts | 2 | 1154 | Bolted to the head legs |
| 100x50 | Cap | 1 | 2000 | Laid flat, ends cut back 30 underneath |
| 50x25 | Rails | 2 | 1800 | |
| 50x25 | Slats | 29 | 545 | 62.8 centres, 20.8 gaps |

Slat positions, measured from each end of a rail to the left edge of each slat: 0, 62.8, 125.6, 188.4, 251.1, 313.9, 376.7, 439.5, 502.3, 565.1, 627.9, 690.6, 753.4, 816.2 and 879.0, where the centre slat sits. Mark half from each end, so any error ends up in the middle.

### Side Table (make 2)

![Side table](renders/table.png)

Each table is 419 x 435 mm, with a 419 x 390 top and shelves at 84, 459 and 609 mm. It stands 20.8 mm (one slat gap) from the end of the headboard.

| Material | Part | Qty | Length (mm) | Notes |
|---|---|---|---|---|
| 50x50 | Back legs | 2 | 799 | |
| 50x50 | Front legs | 2 | 590 | Under the top |
| 50x50 | Shelf rails | 6 | 345 | |
| 200x25 | Shelf boards | 6 | 419 | 2 front boards notched around the front legs |
| 50x25 | Back rails | 2 | 419 | |
| 50x25 | Back slats | 7 | 190 | Same centres as the headboard |
| 100x50 | Cap | 1 | 459 | Laid flat, outer end cut back 15 |

## Cut List

These are totals for one complete bed: base, four boxes, headboard and two tables. The 2.4 m lengths are a first-fit estimate allowing a 3 mm saw cut. Every piece fits in a 2.4 m length (the longest is 2000 mm), so buy a few spare for defects and offcuts.

| Material | Pieces | Total length | 2.4 m lengths |
|---|---|---|---|
| 200x25 | 32 | 22.1 m | 11 |
| 100x50 | 12 | 17.7 m | 9 |
| 100x100 | 5 | 2.2 m | 1 |
| 50x50 | 20 | 9.7 m | 5 |
| 50x25 | 77 | 56.4 m | 26 |
| 12 mm ply | 4 | | 1 sheet, 2400 x 1200 |

## Hardware

These quantities are approximate. Adjust them to suit the joints you use.

| Item | Qty | Where |
|---|---|---|
| M10 bolts, about 200 mm, with nuts and washers | 8 | Rim, corner leg and bearer at each corner (two per leg) |
| M10 bolts, about 120 mm, with nuts and washers | 2 | Through the centre leg's slot and the spine |
| M10 bolts, about 160 mm, with nuts and washers | 4 | Headboard posts to the head legs |
| Structural screws, about 100 mm | 30 | Aprons to legs and rims, bearers to aprons |
| Screws, about 40 mm | 150 | Deck slats and flat boards to the bearers and rims |
| Screws, about 30 mm | 180 | Headboard and table slats, from the back through the rails |
| Screws, about 50 mm | 100 | Boxes (walls into the skids, corners) and side tables |
| Glide tape (UHMW) | about 5 m | Under the box skids |
| Wood glue | | Slats, box corners |

## Assembly

1. **Cut and finish.** Cut everything to the cut list. Batch the repeated parts (slats, box walls) on a mitre saw against a stop block, round over the edges, and oil the slats before assembly. Finishing between slats afterwards is miserable.
2. **Frame.** Stand the corner legs, then bolt each side rim and side bearer to them, with the leg sandwiched in between. Fit the head apron between the head legs and the foot apron across the front of the foot legs. Drop the spine into the slot in the centre leg, bolt it, and screw both ends to the aprons.
3. **Deck.** Screw the flat 200x25 border down onto the rims and bearers (mitre the corners for the cleanest look), then the 20 slats between the head and foot boards at even spacing.
4. **Headboard.** Mark the slat positions on both rails at once. Lay the slats face down on a flat bench against a fence, place the rails on top, and glue and screw through the rails into the slats. Fix the rails to the posts and the cap on top. Bolt the posts to the head legs.
5. **Boxes.** Screw the front, sides and back together, drop in the ply base, then screw everything down into the skids from underneath. Apply glide tape to the skids.
6. **Side tables.** Build each one the same way: legs, shelf rails, shelf boards (notch the front boards of the lower two shelves around the front legs), then the slatted back and cap. Place them one slat gap (about 21 mm) from the ends of the headboard.

## License

Released under the MIT license.

Copyright, 2026, by [Samuel G. D. Williams](http://www.codeotaku.com/samuel-williams).

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in
all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN
THE SOFTWARE.
