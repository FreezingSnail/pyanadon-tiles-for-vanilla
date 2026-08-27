# Compatibility and data-stage validation

This mod targets Factorio 2.1.x. Its required direct dependency is `pyindustrygraphics >= 3.1.0`; this dependency is required in every profile because generated prototypes use its assets.

## Supported profiles

| Profile | Enabled selector mods | Required installation | Content-selection rule |
| --- | --- | --- | --- |
| `base` | Neither `space-age` nor `pyalternativeenergy` | `base`, this mod, `pyindustrygraphics >= 3.1.0` | Base recipe inputs/categories. |
| `space-age` | `space-age`; not `pyalternativeenergy` | Base profile plus the official Space Age mod matching Factorio 2.1.x. | Space Age inputs/categories. |
| `py` | `pyalternativeenergy`; not `space-age` | Base profile plus `pyalternativeenergy`, `pyindustry`, and every hard dependency selected by Factorio's Mod Manager for the installed Py release. | Py inputs/categories. `pyindustry` alone is not a Py profile selector. |
| `py-space-age` | Both `space-age` and `pyalternativeenergy` | All `space-age` and `py` requirements, with one compatible dependency closure. | Space Age takes precedence for shared mode selection; Py-provided prototypes remain supplied by the enabled Py dependency closure. |

`space-age` has precedence because the current loader checks it before `pyalternativeenergy`. Keep that precedence explicit when changing mode detection. Profiles outside this table are unsupported: notably missing `pyindustrygraphics`, a partial Py installation, or a `pyindustry`-only installation. The latter may load as a base/Space Age profile, but is not tested or supported as Py integration.

## Prototype contract

Names below describe tile, item, and recipe families unless noted otherwise. A profile must not define the same prototype name twice; a name provided by Py is acceptable where the table says the family is present.

| Family | `base` | `space-age` | `py` | `py-space-age` |
| --- | --- | --- | --- | --- |
| Coloured base variants: `*-refined-concrete`, `*-tutorial-grid`, `*-concrete`, `*-stone-path` for red, green, blue, orange, yellow, pink, purple, black, brown, cyan, acid | Present | Present | Present; Py may own `*-refined-concrete` | Present; Py may own already-provided names |
| Standalone port tiles: `py-iron-oxide`, `py-limestone`, `py-steel`, `py-nexelit`, `py-asphalt`, `py-coal-tile`, `py-quartz`, `py-aluminium`, `py-iron` | Present | Present | Absent | Present |
| Metal-tint tiles: `py-aluminium-*`, `py-iron-*`, `py-limestone-*` for molybdenum, copper, nickel, zinc, lead, niobium, tin, titanium | Present | Present | Present | Present |
| `bluestone` | Present | Present | Present | Present |

The table is the intended compatibility contract. Recipe-category validity, duplicate prevention, placement fields, and state isolation are remediated by follow-up work; do not treat a profile as certified until its data-stage smoke test passes.

## Repeatable headless smoke test

The repository does not alter a maintainer's `mod-list.json`. Create one isolated Factorio mod directory per profile, install the profile's exact dependency set there, and enable it in that directory's `mod-list.json`. Install this mod in each directory in the same way it would be installed for a release test. Separate directories prevent one profile's enabled mods from changing another's result.

Set `FACTORIO_BIN` to the Factorio executable. On macOS this is commonly `/Applications/factorio.app/Contents/MacOS/factorio`. Set `FACTORIO_MOD_DIRECTORY` to the selected profile's isolated mod directory. Optionally set `FACTORIO_USER_DATA_DIRECTORY` to an isolated Factorio user-data directory and `VALIDATION_OUTPUT_DIRECTORY` to retain generated smoke saves elsewhere.

Run one command for each profile:

```sh
FACTORIO_BIN=/Applications/factorio.app/Contents/MacOS/factorio \
FACTORIO_MOD_DIRECTORY="$HOME/factorio-validation/base/mods" \
scripts/validate-data-stage.sh base

FACTORIO_BIN=/Applications/factorio.app/Contents/MacOS/factorio \
FACTORIO_MOD_DIRECTORY="$HOME/factorio-validation/space-age/mods" \
scripts/validate-data-stage.sh space-age

FACTORIO_BIN=/Applications/factorio.app/Contents/MacOS/factorio \
FACTORIO_MOD_DIRECTORY="$HOME/factorio-validation/py/mods" \
scripts/validate-data-stage.sh py

FACTORIO_BIN=/Applications/factorio.app/Contents/MacOS/factorio \
FACTORIO_MOD_DIRECTORY="$HOME/factorio-validation/py-space-age/mods" \
scripts/validate-data-stage.sh py-space-age
```

The script invokes Factorio headlessly with `--create`. Startup loads each enabled mod through the data stage, so a nonzero exit status is a failed smoke test. It writes a uniquely named save under `validation-output/` by default and never changes `mod-list.json`. Inspect Factorio's output for the first data-stage error; a successful command is necessary but does not replace in-game recipe-visibility or tile-placement checks.

This checkout has no local Factorio executable, so these commands must be run by a maintainer with the matching Factorio installation and profile dependencies.
