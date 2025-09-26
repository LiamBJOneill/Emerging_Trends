extends Button

func _ready() -> void:
	pressed.connect(_button_pressed)

func _button_pressed() -> void:
	if ($"../".host == true):
		Connect.start_server()
	else:
		Connect.start_client()
	get_tree().change_scene_to_file("res://Scenes/debug_island.tscn")
	#$"../Title".visable = false
	#$"../UI_Connection".visable = false
	#$"../colour_control".visable = false
	#$"../Level_Select".visible = false
