local gaming_apps = "^(steam_app.*|gamescope)$"
local gaming_workspace = "9"
local obs_workspace = "10"

hl.window_rule({ match = { class = gaming_apps }, workspace = gaming_workspace })

hl.window_rule({
	match = { class = "com.obsproject.Studio" },
	center = true,
	float = true,
	content = "OBS",
	workspace = obs_workspace,
	size = { "max(monitor_w, monitor_h)*0.60", "min(monitor_w, monitor_h)*0.70" },
})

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
		title = "negative:^(Dolphin.*|Перемещение.*|Создать.*|Создание.*|Распаковка.*|Извлечение.*|Сжатие.*|Упаковка.*|Копирование.*|Выполнение.*|Ход выполнения.*|Настройка.*|Свойства.*|Выбор\\sпрограммы.*)$",
	},
	float = true,
	size = { "max(monitor_w, monitor_h)*0.70", "min(monitor_w, monitor_h)*0.70" },
})

hl.window_rule({
	match = {
		class = "^(org.kde.kdeconnect.daemon|org.kde.keditfiletype)$",
	},
	float = true,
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
