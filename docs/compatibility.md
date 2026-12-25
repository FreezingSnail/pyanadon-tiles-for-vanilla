# Compatibility and data-stage validation

This mod targets Factorio 2.1.x. Its required direct dependency is `pyindustrygraphics >= 3.1.0`; generated prototypes use its assets. `pyalternativeenergy` and `space-age` are optional selectors. They use Factorio's ordered `?` dependency form, so this mod loads after either enabled selector; `pyindustry` is supplied by an enabled `pyalternativeenergy` dependency closure rather than declared independently.

## Release 1.3.0 validation record

Release checks ran on Factorio **2.1.17** (build 87315, mac-arm64) on 27 August 2026. Each profile used its own isolated mod directory plus an isolated `--config` whose `write-data` points at a temporary directory. That isolation keeps the maintainer's `~/Library/Application Support/factorio/mods/mod-list.json` unchanged and avoids contending for the user-data lock held by a running game.

| Requested profile | Result | Evidence / limit |
| --- | --- | --- |
| `base` | **Passed** | An isolated `mod-list.json` disabling `space-age`, `elevated-rails`, `quality`, and `recycler` yields `FeatureFlag expansion = false`, and the data stage exits zero without loading `space-age`. Owned DLC can therefore be excluded, contrary to the 1.2.0 record. |
| `space-age` | **Passed** | The same command with those mods enabled exits zero and loads `space-age` plus this mod's Space Age module. |
| `py` | Not certified | The locally available complete Py closure is tagged `factorio_version: "2.0"`; Factorio 2.1.17 rejects `pyalternativeenergy`, `pyalienlife`, and the remaining required Py packages before the data stage. |
| `py-space-age` | Not run | No Factorio-2.1-compatible Py closure was available; it would fail the same version gate as `py`. |

The table records this machine's release evidence, not a claim that unsupported local packages reflect general mod compatibility. Re-run the Py profiles with a dependency closure built for Factorio 2.1 before marking them certified.

## Supported profiles

| Profile | Enabled selector mods | Required installation | Content-selection rule |
| --- | --- | --- | --- |
| `base` | Neither `space-age` nor `pyalternativeenergy` | `base`, this mod, `pyindustrygraphics >= 3.1.0` | Base recipe inputs/categories. |
| `space-age` | `space-age`; not `pyalternativeenergy` | Base profile plus the official Space Age mod matching Factorio 2.1.x. | Space Age inputs/categories. |
| `py` | `pyalternativeenergy`; not `space-age` | Base profile plus `pyalternativeenergy`, `pyindustry`, and every hard dependency selected by Factorio's Mod Manager for a Py release compatible with the Factorio executable. | Py inputs/categories. `pyindustry` alone is not a Py profile selector. |
| `py-space-age` | Both `space-age` and `pyalternativeenergy` | All `space-age` and `py` requirements, with one compatible dependency closure. | Space Age takes precedence for shared mode selection; Py-provided prototypes remain supplied by the enabled Py dependency closure. |

`space-age` has precedence because the loader checks it before `pyalternativeenergy`. Keep that precedence explicit when changing mode detection. Profiles outside this table are unsupported: notably missing `pyindustrygraphics`, a partial Py installation, a Py closure incompatible with the Factorio executable, or a `pyindustry`-only installation. The latter may load as a base/Space Age profile, but is not tested or supported as Py integration.

## Recipe-category selection

Factorio 2.1 base supplies `advanced-crafting`, `crafting-with-fluid`, `chemistry`, and `oil-processing`; `metallurgy`, `organic`, and `electromagnetics` are supplied by Space Age. Category selection must therefore follow the active mode rather than merely the recipe family.

Mode selection is deterministic: `space-age` is checked before `pyalternativeenergy`, so a profile with both enabled uses Space Age inputs and categories. This intentional precedence applies to every shared recipe family; the enabled Py dependency closure still supplies Py-owned prototypes.

| Recipe family | `base` | `space-age` and `py-space-age` | `py` |
| --- | --- | --- | --- |
| Standalone port tiles | `advanced-crafting` for iron oxide/quartz; `crafting-with-fluid` for limestone/steel/nexelit; `oil-processing` for asphalt; `chemistry` for coal | Existing specialized categories: `advanced-crafting`, `organic`, `metallurgy`, `electromagnetics`, `oil-processing`, and `chemistry` | Not emitted |
| `py-aluminium`, `py-iron` | `crafting-with-fluid` | `metallurgy` | Not emitted |
| Aluminium/iron metal tints | `chemistry` | `metallurgy` | `electrolyzer` |
| Limestone tints and `bluestone` | `chemistry` | `organic` | `electrolyzer` |

Thus base-only data never emits a Space Age- or Py-only recipe category. This guarantees category validity only; mode-specific ingredient availability remains a profile dependency concern.

## Space Age native tile placement

When `space-age` is enabled, the mod leaves official `space-platform-foundation`, `ice-platform`, and `foundation` items and tiles intact until `data-final-fixes`, allowing native and planet-mod placement extensions to load first. It adds enabled, recyclable `fulgoran-paving` and `ice-smooth` items and recipes, using existing official Space Age item icons and valid `crafting` recipes from `stone-brick` and `ice` respectively. These two native terrain tiles intentionally become mineable, returning their matching new item.

At `data-final-fixes`, the five native Space Age tile items—foundation, ice platform, space platform foundation, Fulgoran paving, and smooth ice—receive a `tile_condition` whitelist of every loaded tile prototype. This intentionally permits placement on every loaded tile while retaining mod-added prototypes; Moshine's `moshine-lava` is included because it exists before this phase. Only the two generated tiles become coverable foundations. The module is not loaded in profiles without `space-age`; it adds no image assets. Only the two newly created items use the generated-tile startup stack-size setting.

## Prototype contract

Names below describe tile, item, and recipe families unless noted otherwise. A profile must not define the same prototype name twice; a name provided by Py is acceptable where the table says the family is present.

| Family | `base` | `space-age` | `py` | `py-space-age` |
| --- | --- | --- | --- | --- |
| Coloured base variants: `*-refined-concrete`, `*-tutorial-grid`, `*-concrete`, `*-stone-path` for red, green, blue, orange, yellow, pink, purple, black, brown, cyan, acid | Present | Present | Present; Py may own `*-refined-concrete` | Present; Py may own already-provided names |
| Standalone port tiles: `py-iron-oxide`, `py-limestone`, `py-steel`, `py-nexelit`, `py-asphalt`, `py-coal-tile`, `py-quartz`, `py-aluminium`, `py-iron` | Present | Present | Absent | Present |
| Metal-tint tiles: `py-aluminium-*`, `py-iron-*`, `py-limestone-*` for molybdenum, copper, nickel, zinc, lead, niobium, tin, titanium | Present | Present | Present | Present |
| `bluestone` | Present | Present | Present | Present |
| Space Age native placement: foundation, ice platform, space platform foundation, Fulgoran paving, smooth ice allow every loaded tile; adds Fulgoran paving and smooth ice items/recipes | Absent | Present | Absent | Present |

Existing generated items explicitly use Factorio 2.1's `place_as_tile.result` convention with the documented water-tile condition. At `data-final-fixes`, the five Space Age native tile items receive a sorted whitelist of every loaded tile prototype, so unrestricted placement includes planet-mod tiles rather than excluding them through replaced conditions. Generated templates are deep-copied before per-variant mutation; the shared item template carries a valid `refined-concrete` fallback `icon`/`icon_size` so other mods reading `item.icon` on generated `icons`-based items never inherit a missing placeholder path. A profile is certified only when its exact data-stage smoke test passes.

## Startup settings

All four settings are `int-setting` startup settings with minimum value `1`. They are read in `data-final-fixes.lua`, so a setting change requires restarting/reloading the mod data.

| Setting | Default | Applies to |
| --- | ---: | --- |
| `pyanodon-tiles-for-vanilla-concrete-stack-size` | 100 | `concrete` |
| `pyanodon-tiles-for-vanilla-refined-concrete-stack-size` | 100 | `refined-concrete` |
| `pyanodon-tiles-for-vanilla-stone-brick-stack-size` | 100 | `stone-brick` |
| `pyanodon-tiles-for-vanilla-generated-tile-stack-size` | 1000 | Tile items generated by this mod when present in the active profile |

`locale/en/settings.cfg` provides name and description entries for each setting. The release check confirms the four declarations and their data-final-fixes lookups; Factorio loaded the declarations during the passing Space Age smoke test.

## Repeatable noninteractive smoke test

The repository never alters a maintainer's `mod-list.json`. Create one isolated Factorio mod directory per profile, install the profile's exact dependency set there, and enable it in that directory's `mod-list.json`. Install this mod from its release archive in each directory. Separate directories prevent external mod selections from crossing profile boundaries.

Set `FACTORIO_BIN` to the Factorio executable, `FACTORIO_MOD_DIRECTORY` to the selected isolated mod directory, and optionally `VALIDATION_OUTPUT_DIRECTORY` to keep generated smoke saves outside the checkout. Factorio 2.1.17 on this macOS checkout is at `$HOME/Library/Application Support/Steam/steamapps/common/Factorio/factorio.app/Contents/MacOS/factorio`; other installations may differ.

Run one command for each profile:

```sh
FACTORIO_BIN="$HOME/Library/Application Support/Steam/steamapps/common/Factorio/factorio.app/Contents/MacOS/factorio" \
FACTORIO_MOD_DIRECTORY="$HOME/factorio-validation/base/mods" \
VALIDATION_OUTPUT_DIRECTORY="$HOME/factorio-validation/output" \
scripts/validate-data-stage.sh base

FACTORIO_BIN="$HOME/Library/Application Support/Steam/steamapps/common/Factorio/factorio.app/Contents/MacOS/factorio" \
FACTORIO_MOD_DIRECTORY="$HOME/factorio-validation/space-age/mods" \
VALIDATION_OUTPUT_DIRECTORY="$HOME/factorio-validation/output" \
scripts/validate-data-stage.sh space-age

FACTORIO_BIN="$HOME/Library/Application Support/Steam/steamapps/common/Factorio/factorio.app/Contents/MacOS/factorio" \
FACTORIO_MOD_DIRECTORY="$HOME/factorio-validation/py/mods" \
VALIDATION_OUTPUT_DIRECTORY="$HOME/factorio-validation/output" \
scripts/validate-data-stage.sh py

FACTORIO_BIN="$HOME/Library/Application Support/Steam/steamapps/common/Factorio/factorio.app/Contents/MacOS/factorio" \
FACTORIO_MOD_DIRECTORY="$HOME/factorio-validation/py-space-age/mods" \
VALIDATION_OUTPUT_DIRECTORY="$HOME/factorio-validation/output" \
scripts/validate-data-stage.sh py-space-age
```

The script uses `--mod-directory` and `--create`; it does not pass the obsolete `--headless` flag or unsupported `--user-data-dir` flag. `--create` starts Factorio noninteractively, creates a new map with default map-generation settings, saves it to the supplied path, and exits. Startup loads each enabled mod through the data stage, so a nonzero exit status is a failed smoke test. A successful command is necessary but does not replace in-game recipe-visibility or tile-placement checks.

For an owned-DLC installation, pass an isolated `--config` whose `[path]` section sets `read-data=__PATH__executable__/../data` and a temporary `write-data`. With `space-age`, `elevated-rails`, `quality`, and `recycler` disabled in the profile's `mod-list.json`, Factorio reports `FeatureFlag expansion = false`, which certifies a genuine base-only load. The separate `write-data` directory also lets the smoke test run while the game is open.
