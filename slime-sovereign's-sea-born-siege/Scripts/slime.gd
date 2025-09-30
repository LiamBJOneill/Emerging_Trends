class_name Slime extends CharacterBody3D
# constants for player physics
const gravity : float = 1
const gravityCap : float = -30
const friction : float = .3
const speedCap : float = 0.8
const acceleration : float = .1
const jumpSpeed : float = 10

@export var active := false
var targetPos : Vector3
@export var slimeColour : Color
var jump := false
var navNearest := false

func getTarget():
	targetPos = Vector3(0,-20,0)	

func _ready() -> void:
	self.active = true
	#find point to path to
	getTarget()
	#set slime color
	var rand_color_key = $"../../".allPlayerColours.keys().pick_random()
	print($"../../".allPlayerColours, multiplayer.get_unique_id())
	rpc("setSlimeColour", $"../../".allPlayerColours[rand_color_key])
	

@rpc("any_peer", "call_local")
func setSlimeColour(newColour:Color) -> void:
	print(newColour, str(name))
	$"../../".allSlimeColours[str(name)] = newColour
	slimeColour = $"../../".allSlimeColours[str(name)]
	$Body/Guy.mesh.surface_get_material(0).albedo_color = slimeColour

func setColour() -> void:
	$Body/Guy.mesh.surface_get_material(0).albedo_color = slimeColour

func updateMyColour() -> void:
	setColour()

func _physics_process(_delta : float) -> void:
	#update slime color
	updateMyColour()
	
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
	self.active = true
	
	look_at(targetPos, Vector3.UP, true)
	is_colliding()
	
func is_colliding() -> void:
	for id in get_slide_collision_count():
		var c = get_slide_collision(id)
		if c.get_collider() is RigidBody3D:
			die()
#above bugs when barrellstuffing slimes idk why
#nvm am genius

func die():
	var audio_player = AudioStreamPlayer.new()
	get_parent().get_parent().add_child(audio_player) # Add the player to the scene tree
	audio_player.stream = preload("res://Sound/FX/death.wav")
	audio_player.volume_db = -18.0
	audio_player.play()
	self.queue_free()
