extends Button

func _ready() -> void:
	pressed.connect(_button_pressed)

func _button_pressed() -> void:
	if (Settings.lameCam == true):
		Settings.lameCam = false
		add_theme_color_override("font_color", Settings.lameCamColours["cool"])
		add_theme_color_override("font_pressed_color", Settings.lameCamColours["cool"])
		add_theme_color_override("font_focus_color", Settings.lameCamColours["cool"])
		add_theme_color_override("font_hover_color", Settings.lameCamColours["cool"])
		add_theme_color_override("font_hover_pressed_color", Settings.lameCamColours["cool"])
	else:
		Settings.lameCam = true
		add_theme_color_override("font_color", Settings.lameCamColours["lame"])
		add_theme_color_override("font_pressed_color", Settings.lameCamColours["lame"])
		add_theme_color_override("font_focus_color", Settings.lameCamColours["lame"])
		add_theme_color_override("font_hover_color", Settings.lameCamColours["lame"])
		add_theme_color_override("font_hover_pressed_color", Settings.lameCamColours["lame"])
