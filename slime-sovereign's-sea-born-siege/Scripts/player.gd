class_name PlayerWiz extends CharacterBody3D
@onready var man_first_attempt: Node3D = $PlayerCamController/PlayerCam/ManFirstAttempt

# constants for player physics
const gravity : float = 1
const gravityCap : float = -30
const friction : float = .3
const speedCap : float = 6
const acceleration : float = .8
const jumpSpeed : float = 10
const sprintPercentMod : float = 1.00

var inputRaw : Vector2
var playerMove : Vector3
var speedTarget : float
var playerShoulderCam : Camera3D
var playerColour : Color

func _ready() -> void:
	if(!is_multiplayer_authority()):
		return
	playerShoulderCam = $PlayerCamController/PlayerCam
	for c in man_first_attempt.get_children():
		c.mesh.surface_get_material(0).albedo_color = playerColour
	
func _enter_tree() -> void:
	set_multiplayer_authority(name.to_int())

func _physics_process(_delta : float) -> void:
	if(!is_multiplayer_authority()):
		return
	
	#Spell Block
	if (Input.is_action_just_pressed("Cast") == true):
		$AudioStreamPlayer.play()
		$PlayerCamController.get_child(0).get_child(0).castSpell.rpc(-playerShoulderCam.global_rotation.y, playerShoulderCam.rotation.x)
	
	#Movement Block
	if (Input.is_action_just_pressed("Jump") == true):
		velocity.y = jumpSpeed

	if (Input.is_anything_pressed() == true):
		inputRaw = Input.get_vector("Left", "Right", "Forward", "Backward").rotated(-playerShoulderCam.global_rotation.y)
		playerMove = (transform.basis * Vector3(inputRaw.x, 0, inputRaw.y)).normalized()
		speedTarget = speedCap * (1 + Input.get_action_strength("Sprint") * sprintPercentMod)
		velocity.x = move_toward(velocity.x, playerMove.x * speedTarget, acceleration)
		velocity.z = move_toward(velocity.z, playerMove.z * speedTarget, acceleration)
	else:
		velocity.x = move_toward(velocity.x, 0, friction)
		velocity.z = move_toward(velocity.z, 0, friction)

	# apply gravity & perform net movement
	# print(get_gravity()) built in gravity value look into later
	velocity.y = move_toward(velocity.y, gravityCap, gravity)
	move_and_slide()
