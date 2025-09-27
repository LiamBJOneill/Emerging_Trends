class_name LevelTwo extends Node3D

var tempNode = preload("res://Scenes/spell_projectile.tscn")

var playerOne : PlayerWiz
var tempSpell : SpellProjectile

func _ready() -> void:
	
	var testSpell = tempNode.instantiate()
	testSpell.position = Vector3(0,1,0)
	#add_child(testSpell)
	
	playerOne = PlayerWiz.new()
	tempSpell = SpellProjectile.new()
	#tempSpell.position = $Player.position
	#add_child(tempSpell)
