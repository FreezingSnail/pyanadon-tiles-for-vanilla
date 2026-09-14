local stack_sizes = {
	concrete = settings.startup["pyanodon-tiles-for-vanilla-concrete-stack-size"].value,
	refined_concrete = settings.startup["pyanodon-tiles-for-vanilla-refined-concrete-stack-size"].value,
	stone_brick = settings.startup["pyanodon-tiles-for-vanilla-stone-brick-stack-size"].value,
	generated_tiles = settings.startup["pyanodon-tiles-for-vanilla-generated-tile-stack-size"].value,
}

local base_items = {
	concrete = stack_sizes.concrete,
	["refined-concrete"] = stack_sizes.refined_concrete,
	["stone-brick"] = stack_sizes.stone_brick,
}

for name, stack_size in pairs(base_items) do
	local item = data.raw.item[name]
	if item then
		item.stack_size = stack_size
	end
end

local generated_tile_items = {
	"tutorial-grid",
	"red-tutorial-grid",
	"green-tutorial-grid",
	"blue-tutorial-grid",
	"orange-tutorial-grid",
	"yellow-tutorial-grid",
	"pink-tutorial-grid",
	"purple-tutorial-grid",
	"black-tutorial-grid",
	"brown-tutorial-grid",
	"cyan-tutorial-grid",
	"acid-tutorial-grid",
	"red-concrete",
	"green-concrete",
	"blue-concrete",
	"orange-concrete",
	"yellow-concrete",
	"pink-concrete",
	"purple-concrete",
	"black-concrete",
	"brown-concrete",
	"cyan-concrete",
	"acid-concrete",
	"red-stone-path",
	"green-stone-path",
	"blue-stone-path",
	"orange-stone-path",
	"yellow-stone-path",
	"pink-stone-path",
	"purple-stone-path",
	"black-stone-path",
	"brown-stone-path",
	"cyan-stone-path",
	"acid-stone-path",
	"py-aluminium-molybdenum",
	"py-aluminium-copper",
	"py-aluminium-nickel",
	"py-aluminium-zinc",
	"py-aluminium-lead",
	"py-aluminium-niobium",
	"py-aluminium-tin",
	"py-aluminium-titanium",
	"py-iron-molybdenum",
	"py-iron-copper",
	"py-iron-nickel",
	"py-iron-zinc",
	"py-iron-lead",
	"py-iron-niobium",
	"py-iron-tin",
	"py-iron-titanium",
	"py-limestone-molybdenum",
	"py-limestone-copper",
	"py-limestone-nickel",
	"py-limestone-zinc",
	"py-limestone-lead",
	"py-limestone-niobium",
	"py-limestone-tin",
	"py-limestone-titanium",
	"bluestone",
}

if mods["space-age"] then
	local space_age_generated_tile_items = {
		"fulgoran-paving",
		"ice-smooth",
	}

	for _, name in ipairs(space_age_generated_tile_items) do
		table.insert(generated_tile_items, name)
	end
end

if not (mods["pyalternativeenergy"] and not mods["space-age"]) then
	local profile_generated_tile_items = {
		"red-refined-concrete",
		"green-refined-concrete",
		"blue-refined-concrete",
		"orange-refined-concrete",
		"yellow-refined-concrete",
		"pink-refined-concrete",
		"purple-refined-concrete",
		"black-refined-concrete",
		"brown-refined-concrete",
		"cyan-refined-concrete",
		"acid-refined-concrete",
		"py-iron-oxide",
		"py-limestone",
		"py-steel",
		"py-nexelit",
		"py-asphalt",
		"py-coal-tile",
		"py-quartz",
		"py-aluminium",
		"py-iron",
	}

	for _, name in ipairs(profile_generated_tile_items) do
		table.insert(generated_tile_items, name)
	end
end

for _, name in ipairs(generated_tile_items) do
	local item = data.raw.item[name]
	if item then
		item.stack_size = stack_sizes.generated_tiles
	end
end

-- Planet mods can extend native placement during data-updates. Wait until final fixes, then
-- whitelist every loaded tile instead of replacing their placement definitions earlier.
if mods["space-age"] then
	local tile_names = {}
	for name in pairs(data.raw.tile) do
		table.insert(tile_names, name)
	end
	table.sort(tile_names)

	for _, name in ipairs({ "foundation", "ice-platform", "space-platform-foundation", "fulgoran-paving", "ice-smooth" }) do
		local item = data.raw.item[name]
		if item and item.place_as_tile then
			local placement = item.place_as_tile
			placement.condition_size = 1
			placement.condition = { layers = {} }
			placement.invert = nil
			placement.tile_condition = table.deepcopy(tile_names)
		end
	end
end
