-- Construct generated native-tile items from their source prototypes. Placement becomes
-- unrestricted in data-final-fixes, after planet mods finish registering tiles.
local function placement_from(item_source, tile_name)
	local placement = table.deepcopy(data.raw.item[item_source].place_as_tile)
	placement.result = tile_name
	return placement
end

for _, name in ipairs({ "fulgoran-paving", "ice-smooth" }) do
	local tile = data.raw.tile[name]
	tile.is_foundation = true
	tile.allows_being_covered = true
end

-- Fulgoran paving is reclaimed ruin surfacing, so it costs Fulgora's scrap-chain
-- outputs. Smooth ice is polished ice platform, so it builds on that intermediate.
local generated_tiles = {
	{
		name = "fulgoran-paving",
		item_source = "foundation",
		energy_required = 4,
		result_amount = 4,
		ingredients = {
			{ type = "item", name = "concrete", amount = 5 },
			{ type = "item", name = "stone-brick", amount = 5 },
			{ type = "item", name = "holmium-plate", amount = 1 },
			{ type = "fluid", name = "heavy-oil", amount = 20 },
		},
	},
	{
		name = "ice-smooth",
		item_source = "ice-platform",
		energy_required = 2,
		result_amount = 2,
		ingredients = {
			{ type = "item", name = "ice-platform", amount = 2 },
			{ type = "item", name = "ice", amount = 10 },
			{ type = "fluid", name = "ammonia", amount = 100 },
		},
	},
}

local function recipe_categories_for(ingredient_list)
	for _, ingredient in ipairs(ingredient_list) do
		if ingredient.type == "fluid" then
			return { "crafting-with-fluid" }
		end
	end
	return { "crafting" }
end

for _, definition in ipairs(generated_tiles) do
	local name = definition.name
	local tile = data.raw.tile[name]
	local item = table.deepcopy(data.raw.item[definition.item_source])

	-- These native terrain tiles intentionally become mineable player tiles.
	tile.minable = { mining_time = 0.5, result = name }

	item.name = name
	item.localised_name = { "item-name." .. name }
	item.subgroup = "py-tiles-2"
	item.order = "z[py-space-age]-" .. name
	item.hidden = false
	item.hidden_in_factoriopedia = false
	item.factoriopedia_alternative = nil
	item.place_as_tile = placement_from(definition.item_source, name)

	local recipe = {
		type = "recipe",
		name = name,
		localised_name = { "recipe-name." .. name },
		enabled = true,
		allow_recycling = true,
		energy_required = definition.energy_required,
		categories = recipe_categories_for(definition.ingredients),
		ingredients = definition.ingredients,
		results = { { type = "item", name = name, amount = definition.result_amount } },
	}

	data:extend({ item, recipe })
end
