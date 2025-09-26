extends MultiplayerSpawner

@export var netPlayer : PackedScene
var basePlayer = preload("res://Scenes/player.tscn")

func _ready() -> void:
	multiplayer.peer_connected.connect(summon_player)
	
func summon_player(id : int) -> void :
	if (!multiplayer.is_server()):
		return
	print(id)
	var player : PlayerWiz = netPlayer.instantiate()
	var newName = str(id)
	player.name = newName
	
	#player.playerShoulderCam.make_current()
	#player.global_position = Vector3(33333,3333,33333)
	get_node(spawn_path).add_child(player)
	
	
	#player.position = Vector3(33333,3333,33333)
	print(player.position)
	#get_node(spawn_path).get_child(-1).postion
	#print(player.playerShoulderCam)
