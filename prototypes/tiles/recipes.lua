local active_mod_mode = 1
-- Space Age wins mixed profiles so category and ingredient choices remain one coherent set.
if mods["space-age"] then
	active_mod_mode = 2
elseif mods["pyalternativeenergy"] then
	active_mod_mode = 3
end

local colors_additives = {
	["red"] = {
		{ { "fluid", "heavy-oil", 50 } }, -- base
		{ { "item", "yumako", 2 } }, -- spce
		{}, -- py
	},
	["green"] = {
		{ { "fluid", "lubricant", 50 } }, -- base
		{ { "item", "spoilage", 2 } }, -- spce
		{}, -- py
	},
	["blue"] = {
		{ { "item", "iron-ore", 2 } }, -- base
		{ { "item", "iron-ore", 2 } }, -- spce
		{}, -- py
	},
	["orange"] = {
		{ { "item", "copper-ore", 2 } }, -- base
		{ { "item", "copper-ore", 2 } }, -- spce
		{}, -- py
	},
	["yellow"] = {
		{ { "item", "sulfur", 2 } }, -- base
		{ { "item", "sulfur", 2 } }, -- spce
		{}, -- py
	},
	["pink"] = {
		{ { "fluid", "heavy-oil", 50 }, { "item", "plastic-bar", 2 } }, -- base
		{ { "item", "holmium-ore", 2 } }, -- spce
		{}, -- py
	},
	["purple"] = {
		{ { "fluid", "petroleum-gas", 50 } }, -- base
		{ { "item", "tungsten-ore", 2 } }, -- spce
		{}, -- py
	},
	["black"] = {
		{ { "item", "coal", 2 } }, -- base
		{ { "item", "carbon", 2 } }, -- spce
		{}, -- py
	},
	["brown"] = {
		{ { "item", "wood", 2 } }, -- base
		{ { "item", "wood", 2 } }, -- spce
		{}, -- py
	},
	["cyan"] = {
		{ { "fluid", "lubricant", 50 }, { "item", "iron-ore", 2 } }, -- base
		{ { "item", "lithium", 2 } }, -- spce
		{}, -- py
	},
	["acid"] = {
		{ { "item", "uranium-ore", 2 } }, -- base
		{ { "item", "uranium-ore", 2 } }, -- spce
		{}, -- py
	},
}


return {
	active_mod_mode = active_mod_mode,
	colors_additives = colors_additives,
}
