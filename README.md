# pyanadon tiles for vanilla

Vanilla port of pyanadon tiles, with Space Age-aware recipes where the official expansion is enabled. Includes additional tints of base and Py tiles.

## Tile recipes

`→` gives produced tile items. Profiles: **Base**, **SA** (Space Age; also selected when Py + SA), **Py** (`pyalternativeenergy` without SA). All recipes are enabled from start. `crafting`/`advanced-crafting` use an assembler; `crafting-with-fluid` needs a fluid-capable assembler; `chemistry`, `oil-processing`, `organic`, `metallurgy`, `electromagnetics`, and `electrolyzer` use a chemical plant, oil refinery, biochamber, foundry, electromagnetic plant, and electrolyzer respectively.

### Coloured base tiles

Colours: red, green, blue, orange, yellow, pink, purple, black, brown, cyan, acid. For **Base** / **SA**, add the profile's colour input below to the base item; use `crafting-with-fluid` when that input contains a fluid, otherwise `crafting`. **Py** uses its existing coloured-refined-concrete inputs for all four families.

| Family | Recipe | Output |
| --- | --- | ---: |
| Tutorial grid | 1 concrete | 2 tutorial-grid |
| `*-refined-concrete` | 1 refined concrete + colour input | 2 |
| `*-tutorial-grid` | 1 tutorial-grid + colour input | 1 |
| `*-concrete` | 1 concrete + colour input | 1 |
| `*-stone-path` | 1 stone brick + colour input | 1 |

| Colour | Base input | SA input |
| --- | --- | --- |
| Red | 50 heavy oil | 2 yumako |
| Green | 50 lubricant | 2 spoilage |
| Blue / orange / yellow | 2 iron ore / 2 copper ore / 2 sulfur | same |
| Pink | 50 heavy oil + 2 plastic bars | 2 holmium ore |
| Purple | 50 petroleum gas | 2 tungsten ore |
| Black / brown | 2 coal / 2 wood | 2 carbon / 2 wood |
| Cyan | 50 lubricant + 2 iron ore | 2 lithium |
| Acid | 2 uranium ore | same |

### Standalone port tiles

These are absent from the Py-only profile. Amounts below produce one tile item.

| Tile | Base machine — ingredients | SA machine — ingredients |
| --- | --- | --- |
| py-iron-oxide | Advanced crafting — 5 pipes + 5 iron plates | same |
| py-limestone | Fluid-capable assembler — 50 water + 5 stone | Biochamber — 50 water + 5 stone |
| py-steel | Fluid-capable assembler — 50 water + 5 steel plates | Foundry — 50 molten iron + 5 steel plates |
| py-nexelit | Fluid-capable assembler — 50 lubricant + 5 electronic circuits | Electromagnetic plant — 50 fluoroketone (cold) + 5 electronic circuits |
| py-asphalt | Oil refinery — 50 crude oil + 5 stone | same |
| py-coal-tile | Chemical plant — 50 crude oil + 5 coal | same |
| py-quartz | Advanced crafting — 50 water + 5 stone | Advanced crafting — 50 water + 5 calcite |
| py-aluminium | Fluid-capable assembler — 1 copper plate + 1 steel plate | Foundry — same |
| py-iron | Fluid-capable assembler — 1 iron plate + 1 steel plate | Foundry — same |

### Metal and limestone tints

For each metal (`molybdenum`, `copper`, `nickel`, `zinc`, `lead`, `niobium`, `tin`, `titanium`): `1 py-aluminium` **or** `1 py-iron` + metal input → `2` matching metal-tint tiles. Use a chemical plant in Base, foundry in SA, electrolyzer in Py. Limestone tints use the same machines and formula with `1 py-limestone`; their Py input differs as shown.

| Metal | Base input | SA input | Py metal-tile input | Py limestone input |
| --- | --- | --- | --- | --- |
| Molybdenum | 50 petroleum gas | 2 holmium plates | 3 molybdenum plates + 50 industrial solvent | 3 molybdenum ore + 50 creosote |
| Copper | 2 copper plates | same | 3 copper plates + 50 industrial solvent | 3 copper ore + 50 creosote |
| Nickel | 2 uranium-238 | same | 3 nickel plates + 50 industrial solvent | 3 ore-nickel + 50 creosote |
| Zinc | 2 uranium ore | 2 jelly | 3 zinc plates + 50 industrial solvent | 3 ore-zinc + 50 creosote |
| Lead | 2 coal | 2 carbon | 3 lead plates + 50 industrial solvent | 3 ore-lead + 50 creosote |
| Niobium | 2 iron plates | 2 lithium plates | 3 niobium plates + 50 industrial solvent | 3 niobium ore + 50 creosote |
| Tin | 50 petroleum gas | 2 tungsten plates | 3 tin plates + 50 industrial solvent | 3 ore-tin + 50 creosote |
| Titanium | 50 petroleum gas | 2 holmium plates | 3 titanium plates + 50 industrial solvent | 3 ore-titanium + 50 creosote |

`bluestone` is a limestone-family tile: Base/SA chemical plant — 2 iron ore + 2 stone → 2; Py electrolyzer — 3 kerogen + 50 creosote → 2.

### Space Age native tiles

| Tile | Machine — ingredients | Output |
| --- | --- | ---: |
| Fulgoran paving | Fluid-capable assembler — 5 concrete + 5 stone brick + 1 holmium plate + 20 heavy oil | 4 |
| Smooth ice | Fluid-capable assembler — 2 ice platforms + 10 ice + 100 ammonia | 2 |
| Foundation, ice platform, space platform foundation | Original Space Age recipes unchanged; this mod only permits placement on any surface. | — |


## Startup settings

All are startup settings, applied during `data-final-fixes.lua` and requiring a restart after a change:

- `pyanodon-tiles-for-vanilla-concrete-stack-size` — concrete; default `100`.
- `pyanodon-tiles-for-vanilla-refined-concrete-stack-size` — refined concrete; default `100`.
- `pyanodon-tiles-for-vanilla-stone-brick-stack-size` — stone brick; default `100`.
- `pyanodon-tiles-for-vanilla-generated-tile-stack-size` — tile items generated by this mod; default `1000`.

Supported-profile requirements, expected prototype families, validation limits, and repeatable commands are in [docs/compatibility.md](docs/compatibility.md).
