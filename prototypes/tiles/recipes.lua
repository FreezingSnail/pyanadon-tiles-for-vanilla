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
		{ { "fluid", "blood", 5 } }, -- py
	},
	["green"] = {
		{ { "fluid", "lubricant", 50 } }, -- base
		{ { "item", "spoilage", 2 } }, -- spce
		{ { "item", "guar", 1 } }, -- py
	},
	["blue"] = {
		{ { "item", "iron-ore", 2 } }, -- base
		{ { "item", "iron-ore", 2 } }, -- spce
		{ { "item", "moondrop", 1 } }, -- py
	},
	["orange"] = {
		{ { "item", "copper-ore", 2 } }, -- base
		{ { "item", "copper-ore", 2 } }, -- spce
		{ { "item", "fawogae-substrate", 1 } }, -- py
	},
	["yellow"] = {
		{ { "item", "sulfur", 2 } }, -- base
		{ { "item", "sulfur", 2 } }, -- spce
		{ { "item", "ralesia", 1 } }, -- py
	},
	["pink"] = {
		{ { "fluid", "heavy-oil", 50 }, { "item", "plastic-bar", 2 } }, -- base
		{ { "item", "holmium-ore", 2 } }, -- spce
		{ { "item", "ti-rejects", 1 } }, -- py
	},
	["purple"] = {
		{ { "fluid", "petroleum-gas", 50 } }, -- base
		{ { "item", "tungsten-ore", 2 } }, -- spce
		{ { "fluid", "vpulp3", 2 } }, -- py
	},
	["black"] = {
		{ { "item", "coal", 2 } }, -- base
		{ { "item", "carbon", 2 } }, -- spce
		{ { "item", "carbon-black", 1 } }, -- py
	},
	["brown"] = {
		{ { "item", "wood", 2 } }, -- base
		{ { "item", "wood", 2 } }, -- spce
		{ { "item", "used-comb", 1 } }, -- py
	},
	["cyan"] = {
		{ { "fluid", "lubricant", 50 }, { "item", "iron-ore", 2 } }, -- base
		{ { "item", "lithium", 2 } }, -- spce
		{ { "fluid", "cyanic-acid", 4 } }, -- py
	},
	["acid"] = {
		{ { "item", "uranium-ore", 2 } }, -- base
		{ { "item", "uranium-ore", 2 } }, -- spce
		{ { "fluid", "acetic-acid", 4 } }, -- py
	},
}


return {
	active_mod_mode = active_mod_mode,
	colors_additives = colors_additives,
}
