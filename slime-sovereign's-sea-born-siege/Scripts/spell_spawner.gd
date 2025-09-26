extends Node3D

@export var netSpell : PackedScene
var spellBase = preload("res://Scenes/spell_projectile.tscn")

@rpc("any_peer", "call_local")
func castSpell(playerRot : float) -> void:
	#if (!multiplayer.is_server()):
		#return
	var newSpell = spellBase.instantiate()
	#global_rotation = playerRot
	#newSpell.rotation = transform.basis * playerRot
	print(playerRot)
	var tempVec = Vector2(0, -50).rotated(playerRot)
	newSpell.vectorMotion = (transform.basis * Vector3(tempVec.x, 0, tempVec.y))
	#newSpell.position = transform.basis * Vector3(playerPos.x+2, playerPos.y, playerPos.z)
	newSpell.position = global_position
	
	
	#newSpell.transform.basis = global_transform.basis
	
	#newSpell.rotation = get_parent().global_rotation
	get_parent().get_parent().get_parent().get_parent().add_child(newSpell)
