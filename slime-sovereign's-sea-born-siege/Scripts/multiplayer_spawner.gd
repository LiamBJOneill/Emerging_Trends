extends MultiplayerSpawner
@export var netPlayer : PackedScene

func _ready() -> void:
	if (multiplayer.is_server()):
		summon_player(1)
	multiplayer.peer_connected.connect(summon_player)
	
func summon_player(id : int) -> void :
	if (!multiplayer.is_server()):
		return
	var player : PlayerWiz = netPlayer.instantiate()
	var newName = str(id)
	player.name = newName
	for c in player.get_node("PlayerCamController/PlayerCam/ManFirstAttempt").get_children():
		c.mesh.surface_get_material(0).albedo_color = Settings.playerColourChoice
	get_node(spawn_path).add_child.call_deferred(player)
