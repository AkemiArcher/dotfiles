require("configs.autostart")
require("configs.variables")
require("configs.layerrules")
require("configs.windowrules")
require("configs.workspaces")
require("configs.binds")
require("configs.misc")
require("configs.monitors")
require("configs.environmentvariables")
require("configs.permissions")
require("configs.decorations")
require("configs.animations")
require("configs.workspacerules")
require("configs.layouts")
require("configs.layers")
require("configs.inputs")
require("configs.devices")
require("configs.apps.lumineCapture")
require("configs.apps.boomer")
require("configs.cursor")
require("configs.render")

-- Managed by the Noctalia cursor plugin - edits here are overwritten.

dofile(os.getenv("HOME") .. "/.config/hypr/cursor.lua")

-- For Noctalia Color templates
require("noctalia").apply_theme()
