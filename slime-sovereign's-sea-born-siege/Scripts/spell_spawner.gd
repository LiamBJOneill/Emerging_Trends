extends Node3D

@export var netSpell : PackedScene
var spellBase = preload("res://Scenes/spell_projectile.tscn")

@rpc("any_peer", "call_local")
func castSpell(playerRot : float, camRot : float) -> void:
	var newSpell = spellBase.instantiate()
	var tempVec = Vector2(0, -50).rotated(playerRot)
	newSpell.vectorMotion = (transform.basis * Vector3(tempVec.x, 0, tempVec.y).rotated(Vector3(1, 0, 0).rotated(Vector3(0, 1, 0), -playerRot), camRot))
	newSpell.position = global_position
	newSpell.color = get_parent().get_parent().get_parent().playerColour
	get_parent().get_parent().get_parent().get_parent().add_child(newSpell)
	# the above is terrible redo later
