local config = require("prototypes.tiles.recipes")
local active_mod_mode = config.active_mod_mode

local refined_concrete = table.deepcopy(data.raw["tile"]["refined-concrete"])
local base_tile = table.deepcopy(data.raw["tile"]["refined-concrete"])
base_tile.name = "py-"
base_tile.localised_name = { "tile-name.py-" }
base_tile.hidden = false
base_tile.order = "a[py-tyle]"
base_tile.subgroup = "py-tiles"
base_tile.layer = refined_concrete.layer
base_tile.transition_merges_with_tile_line = { "refined-concrete" }

-- Shared item template: every consumer sets its own icon/icons, but leave a valid
-- fallback icon so downstream mods reading item.icon never see a missing placeholder.
local base_item = {
	type = "item",
	icon = data.raw.item["refined-concrete"].icon,
	icon_size = 64,
	subgroup = "py-tiles",
	order = "z[py-tile]",
	stack_size = 10000,
}

local base_recipe = {
	type = "recipe",
	enabled = true,
	energy_required = 1, -- time to craft in seconds (at crafting speed 1)
}

if active_mod_mode ~= 3 then
	local is_space_age_mode = active_mod_mode == 2
	local base_mode_ingredients = {
		steel = {
			{ type = "fluid", name = "water", amount = 50 },
			{ type = "item", name = "steel-plate", amount = 5 },
		},
		nexelit = {
			{ type = "fluid", name = "lubricant", amount = 50 },
			{ type = "item", name = "electronic-circuit", amount = 5 },
		},
		quartz = {
			{ type = "fluid", name = "water", amount = 50 },
			{ type = "item", name = "stone", amount = 5 },
		},
	}
	local tileNames = {
		{
			"iron-oxide",
			"iron-oxide",
			false,
			"",
			76 + 8,
			{
				{ type = "item", name = "pipe", amount = 5 },
				{ type = "item", name = "iron-plate", amount = 5 },
			},
			{ "advanced-crafting" },
		},
		{
			"limestone",
			"limestone-icon",
			false,
			"",
			77 + 8,
			{
				{ type = "fluid", name = "water", amount = 50 },
				{ type = "item", name = "stone", amount = 5 },
			},
			{ "organic" },
		},
		{
			"steel",
			"steel",
			false,
			"",
			7,
			{
				{ type = "fluid", name = "molten-iron", amount = 50 },
				{ type = "item", name = "steel-plate", amount = 5 },
			},
			{ "metallurgy" },
		},
		{
			"nexelit",
			"nexelit",
			false,
			"",
			75 + 8,
			{
				{ type = "fluid", name = "fluoroketone-cold", amount = 50 },
				{ type = "item", name = "electronic-circuit", amount = 5 },
			},
			{ "electromagnetics" },
		},
		{
			"asphalt",
			"__base__/graphics/terrain/lab-tiles/lab-dark-2.png",
			true,
			"",
			9,
			{
				{ type = "fluid", name = "crude-oil", amount = 50 },
				{ type = "item", name = "stone", amount = 5 },
			},
			{ "oil-processing" },
		},
		{
			"coal-tile",
			"__base__/graphics/terrain/lab-tiles/lab-dark-1.png",
			true,
			"",
			10,
			{
				{ type = "fluid", name = "crude-oil", amount = 50 },
				{ type = "item", name = "coal", amount = 5 },
			},
			{ "chemistry" },
		},
		{
			"quartz",
			"__base__/graphics/terrain/lab-tiles/lab-white.png",
			false,
			"__base__/graphics/terrain/lab-tiles/lab-white.png",
			99,
			{
				{ type = "fluid", name = "water", amount = 50 },
				{ type = "item", name = "calcite", amount = 5 },
			},
			{ "advanced-crafting" },
		},
	}

	for k, tile in ipairs(tileNames) do
		local tileName = tile[1]
		local icon = "__pyindustrygraphics__/graphics/icons/py-" .. tile[2] .. ".png"
		local iconSize = base_item.icon_size
		if tile[2]:sub(1, 1) == "_" then
			icon = tile[2]
			iconSize = 1
		end
		local sprite = "__pyindustrygraphics__/graphics/tiles/py-" .. tileName .. "/py-" .. tileName .. ".png"
		local sCount = 4
		local sScale = 0.5
		if tile[4] ~= "" then
			sprite = tile[4]
			sCount = 1
			sScale = 1
		end

		local sTransistions = false
		local sTransistion = refined_concrete.variants.transition
		if tile[3] then
			sTransistions = true
			sTransistion = {
				mask_layout = {
					inner_corner = {
						spritesheet = "__pyindustrygraphics__/graphics/tiles/py-"
							.. tileName
							.. "-tile/py-"
							.. tileName
							.. "-tile-inner-corner-mask.png",
						count = 8,
						scale = 0.5,
					},
					outer_corner = {
						spritesheet = "__pyindustrygraphics__/graphics/tiles/py-"
							.. tileName
							.. "-tile/py-"
							.. tileName
							.. "-tile-outer-corner-mask.png",
						count = 8,
						scale = 0.5,
					},
					side = {
						spritesheet = "__pyindustrygraphics__/graphics/tiles/py-"
							.. tileName
							.. "-tile/py-"
							.. tileName
							.. "-tile-side-mask.png",
						count = 8,
						scale = 0.5,
					},
					u_transition = {
						spritesheet = "__pyindustrygraphics__/graphics/tiles/py-"
							.. tileName
							.. "-tile/py-"
							.. tileName
							.. "-tile-u-mask.png",
						count = 8,
						scale = 0.5,
					},
					o_transition = {
						spritesheet = "__pyindustrygraphics__/graphics/tiles/py-"
							.. tileName
							.. "-tile/py-"
							.. tileName
							.. "-tile-o-mask.png",
						count = 4,
						scale = 0.5,
					},
				},
			}
		end

		local pyTile = table.deepcopy(base_tile)
		pyTile.name = "py-" .. tileName
		pyTile.localised_name = { "tile-name.py-" .. tileName }
		pyTile.order = "a[py-" .. tileName .. "-tile]"
		pyTile.layer = tile[5]
		pyTile.minable = {
			mining_time = 0.1,
			result = "py-" .. tileName .. "",
		}
		pyTile.variants = {
			main = {
				{
					picture = sprite,
					count = sCount,
					scale = sScale,
					size = 1,
					y = 0,
					line_length = 8,
				},
			},
			empty_transitions = sTransistions,
			transition = sTransistion,
		}
		pyTile.icon_size = iconSize
		pyTile.icon = icon

		local pyItem = table.deepcopy(base_item)
		pyItem.name = "py-" .. tileName .. ""
		pyItem.icon_size = iconSize
		pyItem.icon = icon
		pyItem.place_as_tile = {
			result = "py-" .. tileName,
			condition_size = 1,
			condition = { layers = { water_tile = true } },
		}

		local pyRecipe = table.deepcopy(base_recipe)
		pyRecipe.type = "recipe"
		pyRecipe.name = "py-" .. tileName
		pyRecipe.ingredients = tile[6]
		pyRecipe.results = { { type = "item", name = "py-" .. tileName .. "", amount = 1 } }
		pyRecipe.categories = tile[7]
		if not is_space_age_mode then
			-- Space Age supplies molten-iron, fluoroketone-cold, and calcite, so base profiles
			-- need substitutes for the tiles whose recipes consume them.
			local base_ingredients = base_mode_ingredients[tileName]
			if base_ingredients then
				pyRecipe.ingredients = base_ingredients
			end
			if tileName == "limestone" or tileName == "steel" or tileName == "nexelit" then
				pyRecipe.categories = { "crafting-with-fluid" }
			end
		end

		data:extend({ pyTile, pyItem, pyRecipe })
	end
end


return {
	refined_concrete = refined_concrete,
	tile = base_tile,
	item = base_item,
	recipe = base_recipe,
}
