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
	get_tree().change_scene_to_file("res://Scenes/debug_island.tscn")
