function TOGGLE_LAYOUT(newLayout)
	return function()
		hl.config({ general = { layout = newLayout } })
	end
end
