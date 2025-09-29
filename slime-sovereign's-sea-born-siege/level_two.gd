class_name LevelTwo extends Node3D

@export var allPlayerColours : Dictionary

@rpc("authority", "call_local")
func addPlayerColour(id:int, colour:Color) -> void:
	allPlayerColours[str(id)] = colour
