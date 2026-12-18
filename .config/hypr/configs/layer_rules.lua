local blurWaybarRule = hl.layer_rule({
	name = "blurWaybar",
	match = { namespace = "waybar" },
	blur = true,
})

blurWaybarRule:set_enabled(true)
