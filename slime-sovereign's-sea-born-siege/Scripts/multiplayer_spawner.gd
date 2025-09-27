extends MultiplayerSpawner

@export var netPlayer : PackedScene

func _ready() -> void:
	multiplayer.peer_connected.connect(summon_player)
	
func summon_player(id : int) -> void :
	#if (!multiplayer.is_server()):
		#return
	var player : PlayerWiz = netPlayer.instantiate()
	var newName = str(id)
	player.name = newName
	get_node(spawn_path).add_child(player)
