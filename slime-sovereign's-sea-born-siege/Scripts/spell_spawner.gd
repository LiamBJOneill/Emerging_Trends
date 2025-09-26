extends Node3D

@export var netSpell : PackedScene
var spellBase = preload("res://Scenes/spell_projectile.tscn")

@rpc("any_peer", "call_local")
func castSpell(playerRot : float) -> void:
	var newSpell = spellBase.instantiate()
	var tempVec = Vector2(0, -50).rotated(playerRot)
	newSpell.vectorMotion = (transform.basis * Vector3(tempVec.x, 0, tempVec.y))
	newSpell.position = global_position
	get_parent().get_parent().get_parent().get_parent().add_child(newSpell)
	# the above is terrible redo later
