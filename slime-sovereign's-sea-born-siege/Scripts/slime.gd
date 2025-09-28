class_name Slime extends CharacterBody3D
# constants for player physics
const gravity : float = 1
const gravityCap : float = -30
const friction : float = .3
const speedCap : float = 0.41
const acceleration : float = .1
const jumpSpeed : float = 10

@export var active := true
var targetPos : Vector3

var jump := false
var navNearest := false

func getTarget():
	targetPos = Vector3(0,0,0)
	
func _ready() -> void:
	getTarget()

func _physics_process(_delta : float) -> void:
	#Movement Block
	if (active==true && self.global_position != targetPos):
		velocity.x = move_toward(velocity.x, (targetPos.x - self.global_position.x)*speedCap, acceleration)
		velocity.z = move_toward(velocity.z, (targetPos.z - self.global_position.z)*speedCap, acceleration)
		velocity.y = move_toward(velocity.y, (targetPos.y - self.global_position.y)*speedCap, acceleration)
	else:
		velocity.x = move_toward(velocity.x, 0, friction)
		velocity.z = move_toward(velocity.z, 0, friction)

	# apply gravity & perform net movement
	velocity.y = move_toward(velocity.y, gravityCap, gravity)
	# apply movement
	move_and_slide()
	look_at(targetPos, Vector3.UP, true)
	
func _process(_float) -> void:
	if self.get_last_slide_collision()!= null:
		if self.get_last_slide_collision().get_collider().get_class() == "RigidBody3D":
			self.die()
			#fix above atrocious implement
func die():
	var audio_player = AudioStreamPlayer.new()
	get_parent().get_parent().add_child(audio_player) # Add the player to the scene tree
	audio_player.stream = preload("res://Sound/FX/death.wav")
	audio_player.play()
	self.queue_free()
#above bugs when barrellstuffing slimes idk why
