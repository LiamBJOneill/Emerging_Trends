extends MultiplayerSpawner

@export var netPlayer : PackedScene
var colourId : int

func _ready() -> void:
	if (multiplayer.is_server()):
		summon_player(1)
	multiplayer.peer_connected.connect(summon_player)
	
func summon_player(id : int) -> void :
	if (multiplayer.is_server()):
		var player : PlayerWiz = netPlayer.instantiate()
		var newName = str(id)
		player.name = newName
		$"../".allPlayerColours[str(id)] = Color(.5, .5, .5)
		player.playerColour = $"../".allPlayerColours[str(id)]
		get_node(spawn_path).add_child.call_deferred(player)
