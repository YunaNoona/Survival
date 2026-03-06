extends Resource
class_name GameTheme


static func create_theme() -> Theme:
	var theme := Theme.new()

	# Load button textures from Figma exports
	var normal_tex: Texture2D = load("res://Assets/Figma/Normal.png")
	var hover_tex: Texture2D = load("res://Assets/Figma/Hover.png")
	var selected_tex: Texture2D = load("res://Assets/Figma/Selected.png")
	var empty_tex: Texture2D = load("res://Assets/Figma/Empty.png")

	# Fallback in case textures are missing
	if not normal_tex:
		return theme

	var content_margin := 12.0

	var normal_box := StyleBoxTexture.new()
	normal_box.texture = normal_tex
	normal_box.set_content_margin_all(content_margin)

	var hover_box := StyleBoxTexture.new()
	hover_box.texture = hover_tex if hover_tex else normal_tex
	hover_box.set_content_margin_all(content_margin)

	var pressed_box := StyleBoxTexture.new()
	pressed_box.texture = selected_tex if selected_tex else normal_tex
	pressed_box.set_content_margin_all(content_margin)

	var disabled_box := StyleBoxTexture.new()
	disabled_box.texture = empty_tex if empty_tex else normal_tex
	disabled_box.set_content_margin_all(content_margin)

	var focus_box := StyleBoxTexture.new()
	focus_box.texture = selected_tex if selected_tex else normal_tex
	focus_box.set_content_margin_all(content_margin)

	theme.set_stylebox("normal", "Button", normal_box)
	theme.set_stylebox("hover", "Button", hover_box)
	theme.set_stylebox("pressed", "Button", pressed_box)
	theme.set_stylebox("disabled", "Button", disabled_box)
	theme.set_stylebox("focus", "Button", focus_box)

	return theme


static func apply_to_root(root: Node) -> void:
	if not root:
		return
	var theme := create_theme()
	# Only overwrite if we actually created a themed Button style
	if theme.get_stylebox("normal", "Button"):
		root.theme = theme

