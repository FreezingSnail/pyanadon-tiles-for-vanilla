local tile_templates = require("prototypes.tiles.py-tile")
local config = require("prototypes.tiles.recipes")
local active_mod_mode = config.active_mod_mode
local py_fe_tile = table.deepcopy(tile_templates.tile)
py_fe_tile.name = "py-iron"
py_fe_tile.localised_name = { "tile-name.py-iron" }
py_fe_tile.order = "a[py-iron-tile]"
py_fe_tile.layer = 72
py_fe_tile.minable = {
	mining_time = 0.1,
	result = "py-iron",
}
py_fe_tile.variants = {
	main = {
		{
			picture = "__pyindustrygraphics__/graphics/tiles/py-iron/py-iron.png",
			count = 4,
			scale = 0.5,
			size = 1,
			y = 0,
			line_length = 8,
		},
	},
	empty_transitions = false,
	transition = tile_templates.refined_concrete.variants.transition,
}
py_fe_tile.icon = "__pyindustrygraphics__/graphics/icons/py-iron.png"

local feItem = table.deepcopy(tile_templates.item)
feItem.name = "py-iron"
feItem.icon = "__pyindustrygraphics__/graphics/icons/py-iron.png"
feItem.place_as_tile = {
	result = "py-iron",
	condition_size = 1,
	condition = { layers = { water_tile = true } },
}

local feRecipe = table.deepcopy(tile_templates.recipe)
feRecipe.type = "recipe"
feRecipe.name = "py-iron"
feRecipe.ingredients = {
	{ type = "item", name = "iron-plate", amount = 1 },
	{ type = "item", name = "steel-plate", amount = 1 },
}
feRecipe.results = { { type = "item", name = "py-iron", amount = 1 } }
feRecipe.categories = active_mod_mode == 2 and { "metallurgy" } or { "crafting-with-fluid" }
if active_mod_mode ~= 3 then
	data:extend({ py_fe_tile, feItem, feRecipe })
end

return py_fe_tile
