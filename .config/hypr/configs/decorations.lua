hl.config({
	general = {
		gaps_in = 5,
		gaps_out = 2,

		border_size = 2,

		col = {
			active_border = "rgba(ffffff28)",
			inactive_border = "rgba(59595922)",
		},

		resize_on_border = false,

		allow_tearing = true,
		layout = "scrolling",
	},

	decoration = {
		rounding = 5,
		rounding_power = 1,

		-- Change transparency of focused and unfocused windows
		active_opacity = 1.0,
		inactive_opacity = 1,

		shadow = {
			enabled = true,
			range = 4,
			render_power = 3,
			color = "0xee1a1a1a",
		},

		blur = {
			enabled = true,
			size = 3,
			passes = 1,
			vibrancy = 0.1696,
		},
	},

	animations = {
		enabled = true,
	},

	binds = {
		scroll_event_delay = 150,
	},

	cursor = {
		no_warps = true,
	},
})
