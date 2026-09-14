local config = require("prototypes.tiles.recipes")
local active_mod_mode = config.active_mod_mode
local colors_additives = config.colors_additives
local tile_templates = require("prototypes.tiles.py-tile")
local base_item = tile_templates.item
local base_recipe = tile_templates.recipe

-- Tinting additives include fluids in some profiles, and the default 'crafting'
-- category rejects fluid ingredients.
local function recipe_categories_for(ingredient_list)
	for _, ingredient in ipairs(ingredient_list or {}) do
		if ingredient.type == "fluid" then
			return { "crafting-with-fluid" }
		end
	end
	return { "crafting" }
end

-- Py profile: coloured refined concrete comes from pyindustry, whose recipes are created in
-- pyindustry's data-updates stage, i.e. after every mod's data.lua. Reading them here is
-- impossible regardless of dependency order, so the Py dyes are mirrored in recipes.lua and
-- crafted in Py's own `mixer`.
local py_recipe_categories = { "mixer" }


local colors = {
	{ name = "red", chat_color = { r = 1.000, g = 0.266, b = 0.241 } },
	{ name = "green", chat_color = { r = 0.173, g = 0.824, b = 0.250 } },
	{ name = "blue", chat_color = { r = 0.343, g = 0.683, b = 1.000 } },
	{ name = "orange", chat_color = { r = 1.000, g = 0.630, b = 0.259 } },
	{ name = "yellow", chat_color = { r = 1.000, g = 0.828, b = 0.231 } },
	{ name = "pink", chat_color = { r = 1.000, g = 0.720, b = 0.833 } },
	{ name = "purple", chat_color = { r = 0.821, g = 0.440, b = 0.998 } },
	{ name = "black", chat_color = { r = 0.5, g = 0.5, b = 0.5 } },
	{ name = "brown", chat_color = { r = 0.757, g = 0.522, b = 0.371 } },
	{ name = "cyan", chat_color = { r = 0.335, g = 0.918, b = 0.866 } },
	{ name = "acid", chat_color = { r = 0.708, g = 0.996, b = 0.134 } },
}

if active_mod_mode ~= 3 then
	-- colored crete in py already
	for _, color_data in ipairs(colors) do
		local recipe_items = colors_additives[color_data.name][active_mod_mode]
		local ingredient_list = { { type = "item", name = "refined-concrete", amount = 1 } }
		for _, item in ipairs(recipe_items) do
			table.insert(ingredient_list, { type = item[1], name = item[2], amount = item[3] })
		end
		local name = color_data.name .. "-refined-concrete"
		local tile = data.raw["tile"][name]

		tile.order = "a[color-ref-crete]"
		tile.minable = { mining_time = 0.1, result = name }
		tile.mined_sound = { filename = "__base__/sound/deconstruct-bricks.ogg" }
		tile.collision_mask = { layers = { ground_tile = true } }

		local item = table.deepcopy(base_item)
		item.name = name
		item.order = "a[color-ref-crete]"
		item.subgroup = "py-tiles-2"
		item.icons = {
			{
				icon = data.raw.item["refined-concrete"].icon,
				tint = color_data.chat_color,
				icon_size = 64,
			},
		}
		item.place_as_tile = { result = name, condition_size = 1, condition = { layers = { water_tile = true } } }

		local recipe = table.deepcopy(base_recipe)
		recipe.type = "recipe"
		recipe.name = name
		recipe.ingredients = ingredient_list
		recipe.categories = recipe_categories_for(ingredient_list)
		recipe.results = { { type = "item", name = name, amount = 2 } }

		data:extend({ item, recipe })
	end
end

-- tutorial grid

local tutorial_grid = table.deepcopy(data.raw["tile"]["tutorial-grid"])
tutorial_grid.name = "py-tutorial-grid"
tutorial_grid.order = "a[color-tut-grid]"
tutorial_grid.minable = { mining_time = 0.1, result = "tutorial-grid" }
tutorial_grid.mined_sound = { filename = "__base__/sound/deconstruct-bricks.ogg" }
tutorial_grid.collision_mask = { layers = { ground_tile = true } }
tutorial_grid.hidden = false
tutorial_grid.variants.transition = data.raw["tile"]["concrete"].variants.transition

local item = table.deepcopy(base_item)
item.name = "tutorial-grid"
item.order = "a[color-tut-grid]"
item.subgroup = "py-tiles-2"
item.icons =
	{ {
		icon = "__base__/graphics/terrain/tutorial-grid/tutorial-grid1.png",
		icon_size = 64,
		scale = 0.5,
	} }
item.place_as_tile = { result = tutorial_grid.name, condition_size = 1, condition = { layers = { water_tile = true } } }

local recipe = table.deepcopy(base_recipe)
recipe.type = "recipe"
recipe.name = "tutorial-grid"
recipe.ingredients = {
	{ type = "item", name = "concrete", amount = 1 },
}
recipe.results = { { type = "item", name = "tutorial-grid", amount = 2 } }

data:extend({ tutorial_grid, item, recipe })

for i, color_data in pairs(colors) do
	local name = color_data.name .. "-tutorial-grid"
	local brik = table.deepcopy(tutorial_grid)
	local recipe_items = colors_additives[color_data.name][active_mod_mode]
	local ingredient_list = { { type = "item", name = "tutorial-grid", amount = 1 } }
	for _, item in ipairs(recipe_items) do
		table.insert(ingredient_list, { type = item[1], name = item[2], amount = item[3] })
	end

	-- Py crafts colour tints in the mixer
	local py_categories
	if active_mod_mode == 3 then
		py_categories = py_recipe_categories
	end

	brik.name = name
	brik.localised_name = { "tile-name." .. brik.name }
	brik.hidden = false
	brik.order = "a[color-tutorial-grid]"
	brik.subgroup = "py-tiles"
	brik.layer = tutorial_grid.layer + i
	brik.transition_merges_with_tile_line = { "concrete" }
	brik.minable = { mining_time = 0.1, result = name }
	brik.mined_sound = { filename = "__base__/sound/deconstruct-bricks.ogg" }
	brik.collision_mask = { layers = { ground_tile = true } }
	brik.tint = color_data.chat_color
	brik.variants.transition = data.raw["tile"]["concrete"].variants.transition

	local item = table.deepcopy(base_item)
	item.name = name
	item.order = "a[color-tutorial-grid]"
	item.subgroup = "py-tiles-2"
	item.icons = {
		{
			icon = "__base__/graphics/terrain/tutorial-grid/tutorial-grid1.png",
			tint = color_data.chat_color,
			icon_size = 64,
			scale = 0.5,
		},
	}
	item.place_as_tile = { result = name, condition_size = 1, condition = { layers = { water_tile = true } } }

	local recipe = table.deepcopy(base_recipe)
	recipe.type = "recipe"
	recipe.name = name
	recipe.ingredients = ingredient_list
	recipe.categories = py_categories or recipe_categories_for(ingredient_list)
	recipe.results = { { type = "item", name = name, amount = 1 } }

	data:extend({ brik, item, recipe })
end
-- Concrete
for i, color_data in pairs(colors) do
	local name = color_data.name .. "-concrete"
	local crete = table.deepcopy(data.raw["tile"]["concrete"])
	local recipe_items = colors_additives[color_data.name][active_mod_mode]
	local ingredient_list = { { type = "item", name = "concrete", amount = 1 } }
	for _, item in ipairs(recipe_items) do
		table.insert(ingredient_list, { type = item[1], name = item[2], amount = item[3] })
	end

	-- Py crafts colour tints in the mixer
	local py_categories
	if active_mod_mode == 3 then
		py_categories = py_recipe_categories
	end

	crete.name = color_data.name .. "-concrete"
	crete.localised_name = { "tile-name." .. crete.name }
	crete.hidden = false
	crete.order = "a[color-crete]"
	crete.subgroup = "py-tiles"
	crete.layer = data.raw["tile"]["concrete"].layer + i
	crete.transition_merges_with_tile_line = { "concrete" }
	crete.minable = { mining_time = 0.1, result = name }
	crete.mined_sound = { filename = "__base__/sound/deconstruct-bricks.ogg" }
	crete.collision_mask = { layers = { ground_tile = true } }
	crete.tint = color_data.chat_color

	local item = table.deepcopy(base_item)
	item.name = name
	item.order = "a[color-crete]"
	item.subgroup = "py-tiles-2"
	item.icons = { {
		icon = data.raw.item["concrete"].icon,
		tint = color_data.chat_color,
		icon_size = 64,
	} }
	item.place_as_tile = { result = name, condition_size = 1, condition = { layers = { water_tile = true } } }

	local recipe = table.deepcopy(base_recipe)
	recipe.type = "recipe"
	recipe.name = name
	recipe.ingredients = ingredient_list
	recipe.categories = py_categories or recipe_categories_for(ingredient_list)
	recipe.results = { { type = "item", name = name, amount = 1 } }

	data:extend({ crete, item, recipe })
end

for i, color_data in pairs(colors) do
	local name = color_data.name .. "-stone-path"
	local brik = table.deepcopy(data.raw["tile"]["stone-path"])
	local recipe_items = colors_additives[color_data.name][active_mod_mode]
	local ingredient_list = { { type = "item", name = "stone-brick", amount = 1 } }
	for _, item in ipairs(recipe_items) do
		table.insert(ingredient_list, { type = item[1], name = item[2], amount = item[3] })
	end

	-- Py crafts colour tints in the mixer
	local py_categories
	if active_mod_mode == 3 then
		py_categories = py_recipe_categories
	end

	brik.name = name
	brik.localised_name = { "tile-name." .. brik.name }
	brik.hidden = false
	brik.order = "a[color-stone-path]"
	brik.subgroup = "py-tiles"
	brik.layer = data.raw["tile"]["stone-path"].layer + i
	brik.transition_merges_with_tile_line = { "stone-path" }
	brik.minable = { mining_time = 0.1, result = name }
	brik.mined_sound = { filename = "__base__/sound/deconstruct-bricks.ogg" }
	brik.collision_mask = { layers = { ground_tile = true } }
	brik.tint = color_data.chat_color

	local item = table.deepcopy(base_item)
	item.name = name
	item.order = "a[color-stone-path]"
	item.subgroup = "py-tiles-2"
	item.icons = { {
		icon = data.raw.item["stone-brick"].icon,
		tint = color_data.chat_color,
		icon_size = 64,
	} }
	item.place_as_tile = { result = name, condition_size = 1, condition = { layers = { water_tile = true } } }

	local recipe = table.deepcopy(base_recipe)
	recipe.type = "recipe"
	recipe.name = name
	recipe.ingredients = ingredient_list
	recipe.categories = py_categories or recipe_categories_for(ingredient_list)
	recipe.results = { { type = "item", name = name, amount = 1 } }
	recipe.allow_recycling = false

	data:extend({ brik, item, recipe })
end

