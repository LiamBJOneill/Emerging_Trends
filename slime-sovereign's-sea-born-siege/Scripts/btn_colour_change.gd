extends Button

var currentColour : int

func _ready() -> void:
	currentColour = 0
	pressed.connect(_button_pressed)

func _button_pressed() -> void:
	currentColour = (currentColour + 1)%len(Settings.playerColours)
	$"../ColourPicker".color = Settings.playerColours[currentColour]
