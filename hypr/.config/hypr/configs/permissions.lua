hl.config({
	ecosystem = {
		enforce_permissions = false,
	},
})

hl.permission("^/usr/bin/noctalia$", "screencopy", "allow")
hl.permission("^hl-virtual-keyboard-noctalia$", "keyboard", "allow")
