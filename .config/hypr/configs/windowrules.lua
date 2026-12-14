hl.window_rule({
	-- Fix some dragging issues with XWayland
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},

	no_focus = true,
})

hl.window_rule({
	name = "move-hyprland-run",
	match = { class = "hyprland-run" },

	move = "20 monitor_h-120",
	float = true,
})

hl.window_rule({
	name = "waywallen",
	match = { class = "org.waywallen.waywallen" },

	float = true,
	center = true,
	size = { 1280, 720 },
})

hl.window_rule({
	name = "Twintail Launcher",
	match = { class = "twintaillauncher" },

	float = true,
	center = true,
	size = { 1600, 900 },
})

hl.window_rule({
	match = { class = "^(org\\.kde\\.ark)$" },
	float = true,
	size = { "max(monitor_w, monitor_h)*0.40", "min(monitor_w, monitor_h)*0.40" },
})

hl.window_rule({
	match = { class = "^(dev\\.)?(noctalia\\.Noctalia(\\.Settings)?)$" },
	float = true,
	size = { "monitor_w*0.70", "monitor_h*0.70" },
})
hl.window_rule({
	match = {
		class = "^(org\\.kde\\.dolphin)$",
		title = "negative:^(Moving.*|Create New.*|Extract.*|Compress.*|Copying.*|Progress.*|Configure.*|Properties.*|Choose\\sApplication.*)$",
	},
	float = true,
	size = { "max(monitor_w, monitor_h)*0.70", "min(monitor_w, monitor_h)*0.70" },
})

hl.window_rule({
	match = {
		class = "io.github.ebonjaeger.bluejay",
	},
	float = true,
	center = true,
	size = { 1600, 900 },
})

hl.window_rule({
	match = {
		class = "org.kde.plasma-systemmonitor",
	},
	float = true,
	center = true,
	size = { 1600, 900 },
})

hl.window_rule({ match = { class = "^(steam)$", title = "^(Список друзей)$" }, float = true })

hl.window_rule({
	match = { class = "^(steam)$", title = "^(Записи и скриншоты.*|Скриншот)$" },
	center = true,
	float = true,
})

local suppressMaximizeRule = hl.window_rule({
	-- Ignore maximize requests from all apps. You'll probably like this.
	name = "suppress-maximize-events",
	match = { class = ".*" },

	suppress_event = "maximize",
})
suppressMaximizeRule:set_enabled(true)

hl.window_rule({
	name = "no-border-fullscreen",
	match = { fullscreen = true },
	border_size = 0,
})

hl.window_rule({
	match = { class = "io.github.Faugus.faugus-launcher" },
	center = true,
	float = true,
})
-- hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
--
-- hl.window_rule({
-- 	name = "no-gaps-wtv1",
-- 	match = { float = false, workspace = "w[tv1]" },
-- 	border_size = 0,
-- 	rounding = 0,
-- })
