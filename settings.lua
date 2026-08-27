data:extend({
	{
		type = "int-setting",
		name = "pyanodon-tiles-for-vanilla-concrete-stack-size",
		setting_type = "startup",
		default_value = 100,
		minimum_value = 1,
		order = "a[stack-size]-a[concrete]",
	},
	{
		type = "int-setting",
		name = "pyanodon-tiles-for-vanilla-refined-concrete-stack-size",
		setting_type = "startup",
		default_value = 100,
		minimum_value = 1,
		order = "a[stack-size]-b[refined-concrete]",
	},
	{
		type = "int-setting",
		name = "pyanodon-tiles-for-vanilla-stone-brick-stack-size",
		setting_type = "startup",
		default_value = 100,
		minimum_value = 1,
		order = "a[stack-size]-c[stone-brick]",
	},
	{
		type = "int-setting",
		name = "pyanodon-tiles-for-vanilla-generated-tile-stack-size",
		setting_type = "startup",
		default_value = 1000,
		minimum_value = 1,
		order = "a[stack-size]-d[generated-tiles]",
	},
})
