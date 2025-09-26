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
	#player.postion = Vector3(0,0,3)
	get_node(spawn_path).add_child(player)
	#print(player.playerShoulderCam)
