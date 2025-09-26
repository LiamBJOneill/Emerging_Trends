class_name SpellProjectile extends RigidBody3D

#set up for future slite rng variation in path
var vectorMotion : Vector3
var vecX : int = 0
var vecY : int = 0
var vecZ : int = 0

func _ready():
	vectorMotion += Vector3(vecX, vecY, vecZ)
	linear_velocity = vectorMotion
