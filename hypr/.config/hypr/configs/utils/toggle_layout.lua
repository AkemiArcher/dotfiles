function toggle_layout(newLayout)
	return function()
		hl.config({ general = { layout = newLayout } })
	end
end
