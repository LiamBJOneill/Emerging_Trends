extends MultiplayerSpawner

var preLoadSlime = preload("res://Scenes/slime.tscn")
var nameCount : int
var spawnerId : int

func _ready() -> void:
	nameCount = 1
	Settings.sudoGuid += 1
	spawnerId = Settings.sudoGuid
	#multiplayer.peer_connected.connect(summon_slime)

func _on_slime_timer_timeout() -> void:
	if(multiplayer.is_server()):
		var rand_color_key = $"../../".allPlayerColours.keys().pick_random()
		
		#var rngColours = [randf(),randf(),randf(), 1]
		rpc("summon_slime", $"../../".allPlayerColours[rand_color_key])
	#var newSlime = preLoadSlime.instantiate()
	#nameCount += 1
	#newSlime.name = str(spawnerId) + str(nameCount)
	#newSlime.position = get_parent().global_position
	#get_node(spawn_path).get_parent().add_child(newSlime)

@rpc("authority", "call_local")
func summon_slime(rngColours:Color) -> void :
	var newSlime = preLoadSlime.instantiate()
	nameCount += 1
	newSlime.name = str(spawnerId) + str(nameCount)
	newSlime.position = get_parent().global_position
	newSlime.get_child(0).slimeColour = rngColours
	get_node(spawn_path).get_parent().add_child(newSlime)
