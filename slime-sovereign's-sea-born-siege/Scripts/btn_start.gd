extends Button

func _ready() -> void:
	pressed.connect(_button_pressed)

func _button_pressed() -> void:
	Settings.playerColourChoice = $"../colour_control/btn_colour_change".currentColour
	if ($"../".host == true):
		Settings.addPlayerColour(1, $"../colour_control/ColourPicker".color)
		Connect.start_server()
	else:
		var ip : String
		ip = $"../ipBox".text
		print(ip) # change befive final build, great for testin thow
		Connect.start_client(ip)
		#rpc_id(1 ,"Settings.addPlayerColour", [multiplayer.get_unique_id(), $"../colour_control/ColourPicker".color])
	#Done for everyone
	var tempLv : int
	tempLv = get_parent().get_child(3).get_selected_items()[0]
	match (tempLv):
		0:
			get_tree().change_scene_to_file("res://Scenes/debug_island.tscn")
		1:
			get_tree().change_scene_to_file("res://Scenes/level_two.tscn")
		_:
			get_tree().change_scene_to_file("res://Scenes/debug_island.tscn")
