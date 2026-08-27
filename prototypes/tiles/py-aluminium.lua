local config = require("prototypes.tiles.recipes")
local active_mod_mode = config.active_mod_mode

local refcrete = table.deepcopy(data.raw["tile"]["refined-concrete"])
local py_aluminium_tile = table.deepcopy(data.raw["tile"]["refined-concrete"])
py_aluminium_tile.name = "py-aluminium"
py_aluminium_tile.localised_name = { "tile-name.py-aluminium" }
py_aluminium_tile.hidden = false
py_aluminium_tile.order = "a[color-aluminium-tile]"
py_aluminium_tile.subgroup = "py-tiles"
py_aluminium_tile.layer = 78 + 8
py_aluminium_tile.minable = {
	mining_time = 0.1,
	result = "py-aluminium",
}
py_aluminium_tile.icon = "__pyindustrygraphics__/graphics/icons/py-aluminium.png"
py_aluminium_tile.variants = {
	main = {
		{
			picture = "__pyindustrygraphics__/graphics/tiles/py-aluminium/py-aluminium.png",
			count = 4,
			scale = 0.5,
			size = 1,
			y = 0,
			line_length = 8,
		},
	},
	empty_transitions = false,
	transition = refcrete.variants.transition,
}
py_aluminium_tile.transition_merges_with_tile_line = { "refined-concrete" }

local item = {
	type = "item",
	name = "py-aluminium",
	icon = "__pyindustrygraphics__/graphics/icons/py-aluminium.png",
	subgroup = "py-tiles",
	order = "z[my-tile]",
	place_as_tile = {
		result = "py-aluminium",
		condition_size = 1,
		condition = { layers = { water_tile = true } },
	},
	stack_size = 1000,
}
local recipe = {
	type = "recipe",
	name = "py-aluminium",
	categories = active_mod_mode == 2 and { "metallurgy" } or { "crafting-with-fluid" },
	enabled = true,
	energy_required = 1, -- time to craft in seconds (at crafting speed 1)
	ingredients = {
		{ type = "item", name = "copper-plate", amount = 1 },
		{ type = "item", name = "steel-plate", amount = 1 },
	},
	results = { { type = "item", name = "py-aluminium", amount = 1 } },
}
if active_mod_mode ~= 3 then
	data:extend({ py_aluminium_tile, recipe, item })
end

return py_aluminium_tile
