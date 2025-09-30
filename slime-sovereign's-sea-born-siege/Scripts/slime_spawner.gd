extends MultiplayerSpawner

var preLoadSlime = preload("res://Scenes/slime.tscn")
var nameCount : int
var spawnerId : int

func _ready() -> void:
	nameCount = 1
	Settings.sudoGuid += 1
	spawnerId = Settings.sudoGuid
	if (multiplayer.is_server()):
		pass
	multiplayer.peer_connected.connect(summon_slime)

func _on_slime_timer_timeout() -> void:
	var newSlime = preLoadSlime.instantiate()
	nameCount += 1
	newSlime.name = str(spawnerId) + str(nameCount)
	newSlime.position = get_parent().global_position
	get_node(spawn_path).get_parent().add_child(newSlime)

func summon_slime(_id : int) -> void :
	if (multiplayer.is_server()):
		var newSlime = preLoadSlime.instantiate()
		nameCount += 1
		newSlime.name = str(spawnerId) + str(nameCount)
		newSlime.position = get_parent().global_position
		get_node(spawn_path).get_parent().add_child(newSlime)
