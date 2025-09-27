class_name SpellProjectile extends RigidBody3D

#set up for future slite rng variation in path
var vectorMotion : Vector3
var vecX : int = 0
var vecY : int = 0
var vecZ : int = 0

#projectile life
var lifetime := 10.0

func _ready():
	vectorMotion += Vector3(vecX, vecY, vecZ)
	linear_velocity = vectorMotion

func _process(delta: float) -> void:
	lifetime -= delta
	if lifetime < 0.5:
		self.free()
