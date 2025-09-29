extends MultiplayerSpawner

@export var netPlayer : PackedScene
var colourId : int

func _ready() -> void:
	if (multiplayer.is_server()):
		summon_player(1)
	#colourId = Settings.playerColourChoice.to_rgba32()
	#(str(Settings.playerColourChoice.r) + str(Settings.playerColourChoice.g) + str(Settings.playerColourChoice.b)).to_int()
	multiplayer.peer_connected.connect(summon_player)
	
func summon_player(id : int) -> void :
	if (multiplayer.is_server()):
		var player : PlayerWiz = netPlayer.instantiate()
		var newName = str(id)
		player.name = newName
		#Settings.allPlayerColours[str(id)]
		print($"../".allPlayerColours)
		$"../".allPlayerColours[str(id)] = Color(.5, .5, .5)
		player.playerColour = $"../".allPlayerColours[str(id)] #Color.from_rgba8(id%200, id%3, id%100)
		#print(id)
		print($"../".allPlayerColours)
		#player.updateMyColour()
		get_node(spawn_path).add_child.call_deferred(player)
