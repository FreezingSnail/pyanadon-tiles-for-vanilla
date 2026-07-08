require("prototypes.functions.helpers")
require("prototypes.tiles.py-aluminium")
require("prototypes.tiles.py-iron")
require("prototypes.tiles.recipes")

local tiles = {pyAlTile, pyFeTile}
local categories = {"chemistry"}
if Active_mod_mode == 3 then 
  categories={"electrolyzer"}
end
local ingredients = {
 ["molybdenum"] = {
       {{"fluid", "petroleum-gas",50}}, -- base
       {{"item","holmium-plate", 2}}, -- spce
       {{"item", "molybdenum-plate", 3},
        {"fluid", "industrial-solvent", 50}}, -- py
    },
    ["copper"] = {
       {{"item","copper-plate", 2}}, -- base
       {{"item","copper-plate", 2}}, -- spce
       {{"item", "copper-plate", 3},
        {"fluid", "industrial-solvent", 50}}, -- py
    },
    ["nickel"] = {
       {{"item","uranium-238", 2}}, -- base
       {{"item","uranium-238", 2}}, -- spce
       {{"item", "nickel-plate", 3},
        {"fluid", "industrial-solvent", 50}}, -- py
    },
    ["zinc"] = {
       {{"item","uranium-ore", 2}}, -- base
       {{"item","jelly", 2 }}, -- spce
       {{"item", "zinc-plate", 3},
        {"fluid", "industrial-solvent", 50}}, -- py
    },
    ["lead"] = {
       {{"item","coal", 2 }}, -- base
       {{"item","carbon", 2 }}, -- spce
       {{"item", "lead-plate", 3},
        {"fluid", "industrial-solvent", 50}}, -- py
    },
    ["niobium"] = {
       {{"item","iron-plate", 2}}, -- base
       {{"item","lithium-plate", 2}}, -- spce
       {{"item", "niobium-plate", 3},
        {"fluid", "industrial-solvent", 50}}, -- py
    },
    ["tin"] = {
       {{"fluid", "petroleum-gas",50}}, -- base
       {{"item","tungsten-plate", 2}}, -- spce
       {{"item", "tin-plate", 3},
        {"fluid", "industrial-solvent", 50}}, -- py
    },
    ["titanium"] = {
       {{"fluid", "petroleum-gas",50}}, -- base
       {{"item","holmium-plate", 2}}, -- spce
       {{"item", "titanium-plate", 3},
        {"fluid", "industrial-solvent", 50}}, -- py
    },
}

local metal_tints = {
	{ "molybdenum", "FFE3C2E6",1  },
	{ "copper", "FFEFC586",2  },
	{ "nickel", "FF697E72",3  },
	{ "zinc", "FFADE0CA",4 },
	{ "lead", "FF403C40",5 },
	{ "niobium", "FFC9DAF0",6 },
	{ "tin", "FFC6B2E2",7 },
	{ "titanium", "FFE6BED8",8  },
}
for _, t in pairs(tiles) do
  for _, pair in pairs(metal_tints) do
    local tint = pair[2]
    local name = pair[1]
    local tile = table.deepcopy(t)
    tile.name = t.name .. "-" .. name
    tile.localised_name = { "tile-name." .. tile.name  }
    tile.order = "a[py-"..t.name.."]-" .. name
    tile.subgroup = "py-tiles"
    tile.layer = t.layer + pair[3]
    tile.tint = hex2rgb(tint)
    tile.minable =  {
      mining_time = 0.1,
      result = t.name .. "-".. name
    }
    tile.icons = {
              {icon = t.icon, tint=hex2rgb(tint) },
          }

    local item = {
      type = "item",
      name = tile.name,
      localised_name = { "item-name." .. tile.name  },
      icons = {
              {icon = t.icon, tint=hex2rgb(tint) },
          },
      subgroup = "py-tiles",
      order = "z[py-tile]",
      place_as_tile = {
            result = t.name.."-"..name,
            condition_size = 1,
            condition = {layers={water_tile=true}}
        },
      stack_size = 10000,
    }
    local recipe_items = ingredients[name][Active_mod_mode]
    local ingredient_list = {{type = "item", name = t.name, amount = 1}}
    for _, item in ipairs(recipe_items) do
      table.insert(ingredient_list, {type = item[1], name = item[2], amount = item[3]})
    end
    
    local recipe = {
      type = "recipe",
      name = t.name.."-"..name.."-recipe",
      categories = categories,
      localised_name = { "recipe-name." .. tile.name  },
      enabled = true,
      energy_required = 1, -- time to craft in seconds (at crafting speed 1)
      ingredients = ingredient_list,
      results = {{type = "item", name = t.name.."-"..name, amount = 2}},
      auto_recycle = false 
    }

    data:extend{ tile, recipe, item }
  end
end