class_name LevelTwo extends Node3D

@export var allPlayerColours : Dictionary

func _ready() -> void:
	#multiplayer.peer_connected.connect(addPlayerColour)
	pass

@rpc("authority", "call_local")
func addPlayerColour(id:int, colour:Color) -> void:
	allPlayerColours[str(id)] = colour
