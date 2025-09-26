extends Node3D

@export var netSpell : PackedScene
var spellBase = preload("res://Scenes/spell_projectile.tscn")

func castSpell(playerRot:Vector3) -> void:
	var newSpell = spellBase.instantiate()
	newSpell.position = global_position
	rotation = playerRot
	newSpell.transform.basis = global_transform.basis
	
	#newSpell.rotation = get_parent().global_rotation
	get_parent().get_parent().add_child(newSpell)
