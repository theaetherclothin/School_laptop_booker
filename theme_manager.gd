class_name ThemeManager

static func apply_app_theme(node: Node) -> void:
	# Create a dark background rect if it doesn't exist
	if not node.has_node("Background"):
		var bg := ColorRect.new()
		bg.name = "Background"
		bg.color = Color("#121824") # Dark navy blue
		bg.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
		node.add_child(bg)
		node.move_child(bg, 0) # Send to back

static func style_button(btn: Button, accent_color: Color = Color("#2563EB")) -> void:
	# Create rounded flat style for buttons
	var style_normal := StyleBoxFlat.new()
	style_normal.bg_color = accent_color
	style_normal.corner_radius_top_left = 8
	style_normal.corner_radius_top_right = 8
	style_normal.corner_radius_bottom_left = 8
	style_normal.corner_radius_bottom_right = 8
	style_normal.content_margin_top = 10
	style_normal.content_margin_bottom = 10
	
	var style_hover = style_normal.duplicate()
	style_hover.bg_color = accent_color.lightened(0.15)

	btn.add_theme_stylebox_override("normal", style_normal)
	btn.add_theme_stylebox_override("hover", style_hover)
	btn.add_theme_stylebox_override("pressed", style_normal)
