extends Node
var lameCam : bool = false
const lameCamColours : Dictionary = {"lame" : Color(0.172, 1.096, 0.0), "cool" : Color(1.096, 0.125, 0.0)}
const playerColours : Array = [Color(1.0, 0.125, 0.169),
Color(0.063, 0.125, 0.961), Color(0.172, 1.096, 0.0),
Color(0.596, 0.0, 1.0), Color(1.0, 1.0, 0.0),
Color(1.0, 0.125, 0.961), Color(0.899, 0.565, 0.0)]
@export var playerColourChoice : int
var allPlayerColours : Dictionary
var sudoGuid : int = 11

#func _ready() -> void:
	#multiplayer.peer_connected.connect(addPlayerColour)

@rpc("any_peer")
func getPlayerColour(id:int) -> Color:
	if (id == multiplayer.get_remote_sender_id()):
		pass
	return playerColourChoice

#@rpc("any_peer", "call_local")
func addPlayerColour(id:int, colour:Color) -> void:
	allPlayerColours[str(id)] = colour

func colourMap() -> int:
	return 0
	
