#!/usr/bin/env bash
set -euo pipefail

repository_root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)

if grep -rn -F '__pyindustrygraphics__/graphics/icons/py-.png' "$repository_root/prototypes"; then
	printf 'placeholder pyindustrygraphics icon path found in prototypes\n' >&2
	exit 1
fi

if ! grep -q -F 'icon = data.raw.item["refined-concrete"].icon,' "$repository_root/prototypes/tiles/py-tile.lua"; then
	printf 'shared item template must keep a valid fallback icon\n' >&2
	exit 1
fi

printf 'prototype icon guard passed\n'
