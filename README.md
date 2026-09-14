# pyanadon tiles for vanilla

Vanilla port of Pyanodon tiles. Space Age-aware recipes when Space Age enabled. Extra base + Py tile tints.

## Profiles

| Profile | Active when |
| --- | --- |
| **Base** | No Space Age, no `pyalternativeenergy` |
| **SA** | Space Age, including Py + Space Age |
| **Py** | `pyalternativeenergy`, no Space Age |

All recipes unlocked from start.

Machine labels: `crafting` / `advanced-crafting`: assembler. `crafting-with-fluid`: fluid-capable assembler. `chemistry`: chemical plant. `oil-processing`: oil refinery. `organic`: biochamber. `metallurgy`: foundry. `electromagnetics`: electromagnetic plant. `electrolyzer`: electrolyzer.

## Tile recipes

`→` means produced tile items.

### Coloured base tiles

Colours: red, green, blue, orange, yellow, pink, purple, black, brown, cyan, acid.

Base / SA: add profile colour input below to base item. Use `crafting-with-fluid` for fluid input; otherwise `crafting`. Py: `mixer`, with the same dyes pyindustry uses for coloured refined concrete (`*-refined-concrete` itself comes from pyindustry in the Py profile).

| Family | Recipe | Output |
| --- | --- | ---: |
| Tutorial grid | 1 concrete | 2 tutorial-grid |
| `*-refined-concrete` | 1 refined concrete + colour input | 2 |
| `*-tutorial-grid` | 1 tutorial-grid + colour input | 1 |
| `*-concrete` | 1 concrete + colour input | 1 |
| `*-stone-path` | 1 stone brick + colour input | 1 |

| Colour | Base input | SA input | Py dye |
| --- | --- | --- | --- |
| Red | 50 heavy oil | 2 yumako | 5 blood |
| Green | 50 lubricant | 2 spoilage | 1 guar |
| Blue / orange / yellow | 2 iron ore / 2 copper ore / 2 sulfur | same | 1 moondrop / 1 fawogae substrate / 1 ralesia |
| Pink | 50 heavy oil + 2 plastic bars | 2 holmium ore | 1 Ti rejects |
| Purple | 50 petroleum gas | 2 tungsten ore | 2 vpulp3 |
| Black / brown | 2 coal / 2 wood | 2 carbon / 2 wood | 1 carbon black / 1 used comb |
| Cyan | 50 lubricant + 2 iron ore | 2 lithium | 4 cyanic acid |
| Acid | 2 uranium ore | same | 4 acetic acid |

### Port tiles

Absent from Py-only profile. Amounts produce 1 tile item.

| Tile | Base machine + ingredients | SA machine + ingredients |
| --- | --- | --- |
| py-iron-oxide | Advanced crafting: 5 pipes + 5 iron plates | same |
| py-limestone | Fluid-capable assembler: 50 water + 5 stone | Biochamber: 50 water + 5 stone |
| py-steel | Fluid-capable assembler: 50 water + 5 steel plates | Foundry: 50 molten iron + 5 steel plates |
| py-nexelit | Fluid-capable assembler: 50 lubricant + 5 electronic circuits | Electromagnetic plant: 50 fluoroketone (cold) + 5 electronic circuits |
| py-asphalt | Oil refinery: 50 crude oil + 5 stone | same |
| py-coal-tile | Chemical plant: 50 crude oil + 5 coal | same |
| py-quartz | Advanced crafting: 50 water + 5 stone | Advanced crafting: 50 water + 5 calcite |
| py-aluminium | Fluid-capable assembler: 1 copper plate + 1 steel plate | Foundry: same |
| py-iron | Fluid-capable assembler: 1 iron plate + 1 steel plate | Foundry: same |

### Metal + limestone tints

Each metal: `1 py-aluminium` **or** `1 py-iron` + metal input → `2` matching metal-tint tiles. Base: chemical plant. SA: foundry. Py: electrolyzer. Limestone tints use same machine/formula with `1 py-limestone`; Py input differs below.

| Metal | Base input | SA input | Py metal-tile input | Py limestone input |
| --- | --- | --- | --- | --- |
| Molybdenum | 50 petroleum gas | 2 holmium plates | 3 molybdenum plates + 50 industrial solvent | 3 molybdenum ore + 50 creosote |
| Copper | 2 copper plates | same | 3 copper plates + 50 industrial solvent | 3 copper ore + 50 creosote |
| Nickel | 2 uranium-238 | same | 3 nickel plates + 50 industrial solvent | 3 ore-nickel + 50 creosote |
| Zinc | 2 uranium ore | 2 jelly | 3 zinc plates + 50 industrial solvent | 3 ore-zinc + 50 creosote |
| Lead | 2 coal | 2 carbon | 3 lead plates + 50 industrial solvent | 3 ore-lead + 50 creosote |
| Niobium | 2 iron plates | 2 lithium plates | 3 niobium plates + 50 industrial solvent | 3 niobium ore + 50 creosote |
| Tin | 50 petroleum gas | 2 tungsten plates | 3 tin plates + 50 industrial solvent | 3 tin ore + 50 creosote |
| Titanium | 50 petroleum gas | 2 holmium plates | 3 titanium plates + 50 industrial solvent | 3 titanium ore + 50 creosote |

`bluestone`: limestone-family tile. Base / SA chemical plant: 2 iron ore + 2 stone → 2. Py electrolyzer: 3 kerogen + 50 creosote → 2.

### Space Age native tiles

| Tile | Machine + ingredients | Output |
| --- | --- | ---: |
| Fulgoran paving | Fluid-capable assembler: 5 concrete + 5 stone brick + 1 holmium plate + 20 heavy oil | 4 |
| Smooth ice | Fluid-capable assembler: 2 ice platforms + 10 ice + 100 ammonia | 2 |
| Foundation, ice platform, space platform foundation | Vanilla recipe unchanged. Placement allowed on every loaded tile. | unchanged |

## Startup settings

Applied in `data-final-fixes.lua`. Restart after change.

- `pyanodon-tiles-for-vanilla-concrete-stack-size`: concrete. Default `100`.
- `pyanodon-tiles-for-vanilla-refined-concrete-stack-size`: refined concrete. Default `100`.
- `pyanodon-tiles-for-vanilla-stone-brick-stack-size`: stone brick. Default `100`.
- `pyanodon-tiles-for-vanilla-generated-tile-stack-size`: mod tile items. Default `1000`.

Profile req, expected prototype families, validation limits, repeatable commands: [docs/compatibility.md](docs/compatibility.md).
