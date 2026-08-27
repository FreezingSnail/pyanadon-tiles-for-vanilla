#!/usr/bin/env bash
set -euo pipefail

repository_root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
locale_file=${1:-"$repository_root/locale/en/locale.cfg"}

if [[ ! -f "$locale_file" ]]; then
	printf 'locale file not found: %s\n' "$locale_file" >&2
	exit 66
fi

expected_names=(
	tutorial-grid
	red-refined-concrete
	green-refined-concrete
	blue-refined-concrete
	orange-refined-concrete
	yellow-refined-concrete
	pink-refined-concrete
	purple-refined-concrete
	black-refined-concrete
	brown-refined-concrete
	cyan-refined-concrete
	acid-refined-concrete
	red-concrete
	green-concrete
	blue-concrete
	orange-concrete
	yellow-concrete
	pink-concrete
	purple-concrete
	black-concrete
	brown-concrete
	cyan-concrete
	acid-concrete
	red-stone-path
	green-stone-path
	blue-stone-path
	orange-stone-path
	yellow-stone-path
	pink-stone-path
	purple-stone-path
	black-stone-path
	brown-stone-path
	cyan-stone-path
	acid-stone-path
	red-tutorial-grid
	green-tutorial-grid
	blue-tutorial-grid
	orange-tutorial-grid
	yellow-tutorial-grid
	pink-tutorial-grid
	purple-tutorial-grid
	black-tutorial-grid
	brown-tutorial-grid
	cyan-tutorial-grid
	acid-tutorial-grid
	py-iron-oxide
	py-limestone
	py-steel
	py-nexelit
	py-asphalt
	py-coal-tile
	py-quartz
	py-aluminium
	py-iron
	py-aluminium-molybdenum
	py-aluminium-copper
	py-aluminium-nickel
	py-aluminium-zinc
	py-aluminium-lead
	py-aluminium-niobium
	py-aluminium-tin
	py-aluminium-titanium
	py-iron-molybdenum
	py-iron-copper
	py-iron-nickel
	py-iron-zinc
	py-iron-lead
	py-iron-niobium
	py-iron-tin
	py-iron-titanium
	py-limestone-molybdenum
	py-limestone-copper
	py-limestone-nickel
	py-limestone-zinc
	py-limestone-lead
	py-limestone-niobium
	py-limestone-tin
	py-limestone-titanium
	bluestone
)

expected_space_age_item_recipe_names=(
	fulgoran-paving
	ice-smooth
)

entry_count() {
	awk -v section="$1" -v name="$2" '
		$0 == "[" section "]" { in_section = 1; next }
		in_section && /^\[/ { exit }
		in_section && index($0, "=") && substr($0, 1, index($0, "=") - 1) == name { count++ }
		END { print count + 0 }
	' "$locale_file"
}

entry_value() {
	awk -v section="$1" -v name="$2" '
		$0 == "[" section "]" { in_section = 1; next }
		in_section && /^\[/ { exit }
		in_section && index($0, "=") && substr($0, 1, index($0, "=") - 1) == name {
			print substr($0, index($0, "=") + 1)
			exit
		}
	' "$locale_file"
}

failed=0
for section in tile-name item-name recipe-name; do
	for name in "${expected_names[@]}"; do
		count=$(entry_count "$section" "$name")
		if [[ $count != 1 ]]; then
			printf 'expected one [%s] %s entry, found %s\n' "$section" "$name" "$count" >&2
			failed=1
		fi
	done
done

for section in item-name recipe-name; do
	for name in "${expected_space_age_item_recipe_names[@]}"; do
		count=$(entry_count "$section" "$name")
		if [[ $count != 1 ]]; then
			printf 'expected one [%s] %s entry, found %s\n' "$section" "$name" "$count" >&2
			failed=1
		fi
	done
done

for section in tile-name item-name recipe-name; do
	if [[ $(entry_value "$section" py-asphalt) != 'Py Asphalt tile' ]]; then
		printf 'invalid [%s] py-asphalt value\n' "$section" >&2
		failed=1
	fi
done

if ((failed)); then
	exit 1
fi

printf 'locale coverage passed: %d shared names and %d Space Age item/recipe names\n' \
	"${#expected_names[@]}" "${#expected_space_age_item_recipe_names[@]}"
