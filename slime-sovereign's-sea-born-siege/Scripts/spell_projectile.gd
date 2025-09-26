class_name SpellProjectile extends RigidBody3D

#set up for only forward movement
var vectorMotion : Vector3
var vecX : int = 0
var vecY : int = 0
var vecZ : int = -50
var intPos : Vector3
var intRot : Vector3

func _ready():
	vectorMotion = transform.basis * Vector3(vecX, vecY, vecZ)
	linear_velocity =vectorMotion
	#global_position = intPos
	#global_rotation = intRot

#func _physics_process(_delta: float) -> void:
	#
	#move_and_collide(vectorMotion)
