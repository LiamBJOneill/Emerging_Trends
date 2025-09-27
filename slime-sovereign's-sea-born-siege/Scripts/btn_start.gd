extends Button

func _ready() -> void:
	pressed.connect(_button_pressed)

func _button_pressed() -> void:
	if ($"../".host == true):
		Connect.start_server()
	else:
		var ip : String
		ip = $"../ipBox".text
		print(ip) # change befive final build, great for testin thow
		Connect.start_client(ip)
	#Insert switch case later for more levels
	var tempLv : int
	tempLv = get_parent().get_child(3).get_selected_items()[0]
	match (tempLv):
		0:
			get_tree().change_scene_to_file("res://Scenes/level_two.tscn")
		1:
			get_tree().change_scene_to_file("res://Scenes/debug_island.tscn")
		_:
			get_tree().change_scene_to_file("res://Scenes/debug_island.tscn")
