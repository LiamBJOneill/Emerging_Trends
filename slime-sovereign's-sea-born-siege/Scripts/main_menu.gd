extends Control

var host : bool
var colour : String
@export var level : int

func _ready() -> void:
	$Level_Select.select(1)
	host = true
	pass
