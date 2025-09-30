class_name LevelTwo extends Node3D

@export var allPlayerColours : Dictionary
@export var allSlimeColours : Dictionary

@rpc("authority", "call_local")
func addPlayerColour(id:int, colour:Color) -> void:
	allPlayerColours[str(id)] = colour

@rpc("authority", "call_local")
func addSlimeColour(id:int, colour:Color) -> void:
	allSlimeColours[str(id)] = colour
