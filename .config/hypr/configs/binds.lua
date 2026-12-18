require("configs.utils.layout_bind")
require("configs.utils.toggle_layout")

local mainMod = "SUPER"
local noctalia_call = "noctalia msg "

-- Open Applications
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(TERMINAL), { description = "Open terminal" })
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(FILEMANAGER), { description = "Open file manager" })
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd(BROWSER), { description = "Open browser" })
hl.bind(mainMod .. " + CTRL + C", hl.dsp.exec_cmd(CLASHVERGE), { description = "Open Clash Verge Rev" })
hl.bind(mainMod .. " + ESCAPE", hl.dsp.exec_cmd(SYSTEMMONITOR), { description = "Open system monitor" })
hl.bind(mainMod .. " + CTRL + S", hl.dsp.exec_cmd(STEAM), { description = "Open Steam" })
hl.bind(mainMod .. " + CTRL + D", hl.dsp.exec_cmd(DISCORD), { description = "Open Discord" })

-- Window Manipulation
hl.bind(mainMod .. " + D", hl.dsp.window.fullscreen({ layout_aware = false }))
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = 1, layout_aware = false }))
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.exec_cmd("hyprctl kill"))
hl.bind(mainMod .. " + O", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + SHIFT + O", function()
	hl.dispatch(hl.dsp.window.float({ action = "toggle" }))
	hl.dispatch(hl.dsp.window.center())
end)
-- hl.bind(mainMod .. " + SHIFT + O", hl.dsp.exec_cmd("~/.config/hypr/hyprland-window-pop-and-pin"))
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit")) -- dwindle only
hl.bind(mainMod .. " + CTRL + right", hl.dsp.window.resize({ x = 100, y = 0, relative = true }))
hl.bind(mainMod .. " + CTRL + left", hl.dsp.window.resize({ x = -100, y = 0, relative = true }))
hl.bind(mainMod .. " + CTRL + up", hl.dsp.window.resize({ x = 0, y = 100, relative = true }))
hl.bind(mainMod .. " + CTRL + down", hl.dsp.window.resize({ x = 0, y = -100, relative = true }))

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))

--Layouts Binds
hl.bind(
	mainMod .. " + SHIFT + Right",
	LAYOUT_BIND({
		scrolling = hl.dsp.layout("swapcol r"),
		dwindle = hl.dsp.window.move({ direction = "r" }),
		master = hl.dsp.window.move({ direction = "r" }),
	})
)
hl.bind(
	mainMod .. " + SHIFT + Left",
	LAYOUT_BIND({
		scrolling = hl.dsp.layout("swapcol l"),
		dwindle = hl.dsp.window.move({ direction = "l" }),
		master = hl.dsp.window.move({ direction = "l" }),
	})
)
hl.bind(
	mainMod .. " + SHIFT + Up",
	LAYOUT_BIND({
		dwindle = hl.dsp.window.move({ direction = "u" }),
		master = hl.dsp.window.move({ direction = "u" }),
	})
)
hl.bind(
	mainMod .. " + SHIFT + Down",
	LAYOUT_BIND({
		dwindle = hl.dsp.window.move({ direction = "d" }),
		master = hl.dsp.window.move({ direction = "d" }),
	})
)

-- hl.bind(mainMod .. " + CTRL + Left", hl.dsp.window.swap({ direction = "l" }))
-- hl.bind(mainMod .. " + CTRL + Right", hl.dsp.window.swap({ direction = "r" }))
-- hl.bind(mainMod .. " + CTRL + Up", hl.dsp.window.swap({ direction = "u" }))
-- hl.bind(mainMod .. " + CTRL + Down", hl.dsp.window.swap({ direction = "d" }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
	local key = i % 10 -- 10 maps to key 0
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i, follow = false }))
	hl.bind(mainMod .. " + CTRL + " .. key, hl.dsp.window.move({ workspace = i, follow = true }))
end

-- Changing tiling mode
hl.bind(mainMod .. " + F10", TOGGLE_LAYOUT("scrolling"))
hl.bind(mainMod .. " + F11", TOGGLE_LAYOUT("dwindle"))
hl.bind(mainMod .. " + F12", TOGGLE_LAYOUT("master"))

-- Example special workspace (scratchpad)
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Moving through existing workspaces with mainMod + scroll and PAGE_UP/DOWN Buttons
local wsBinds = {
	{ "mouse_down", "e+1" },
	{ "PAGE_DOWN", "e+1" },
	{ "mouse_up", "e-1" },
	{ "PAGE_UP", "e-1" },
}

for _, bind in ipairs(wsBinds) do
	hl.bind(mainMod .. " + " .. bind[1], hl.dsp.focus({ workspace = bind[2] }))
end

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMicMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
	{ locked = true, repeating = true }
)
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

-- Noctalia Shell
hl.bind(mainMod .. " + Tab", hl.dsp.exec_cmd(noctalia_call .. "window-switcher"))
hl.bind(mainMod .. " + Z", hl.dsp.exec_cmd(noctalia_call .. "settings-toggle"))
hl.bind(mainMod .. " + X", hl.dsp.exec_cmd(noctalia_call .. "panel-toggle control-center"))

hl.bind(mainMod .. " + Alt_L", hl.dsp.exec_cmd(noctalia_call .. "panel-toggle launcher"))
hl.bind(mainMod .. " + period", hl.dsp.exec_cmd(noctalia_call .. "panel-toggle launcher /kao"))
hl.bind(mainMod .. " + SLASH", hl.dsp.exec_cmd(noctalia_call .. "panel-toggle launcher /shb ''"))
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd(noctalia_call .. "session lock"))
hl.bind(mainMod .. " + END", hl.dsp.exec_cmd(noctalia_call .. "panel-toggle session"))

hl.bind(mainMod .. " + V", hl.dsp.exec_cmd(noctalia_call .. "panel-toggle clipboard"))
hl.bind(mainMod .. " + A", hl.dsp.exec_cmd(noctalia_call .. "panel-toggle control-center notifications"))
hl.bind(mainMod .. " + P", hl.dsp.exec_cmd(noctalia_call .. "panel-toggle ashur-d/wallpaper-widget:hub"))
hl.bind(
	mainMod .. " + CTRL + P",
	hl.dsp.exec_cmd(noctalia_call .. "panel-toggle noctalia/mpvpaper:picker"),
	{ description = "Open mpvpaper" }
)

hl.bind(
	mainMod .. " + SHIFT + P",
	hl.dsp.exec_cmd(noctalia_call .. "panel-toggle noctalia/wallhaven:browser"),
	{ description = "Open wallhaven" }
)
