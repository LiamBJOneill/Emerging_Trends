extends SpringArm3D

var camYaw : float
var camPitch : float
const camPitchBounds : Dictionary = {"max" : 0, "min" : -PI/4} # make dependant on zoom later
const camRotationMod : float = 100 # need to make dependant on screen size or something later

@export var spellSpawnerPos : Vector3

func _ready():
	if (is_multiplayer_authority()):
		#$PlayerCam.make_current()
		pass
	pass

func rotateCam(event : InputEventMouseMotion) -> void:
		camYaw = event.relative[0]
		camPitch = event.relative[1]
		rotate_y(camYaw/camRotationMod)
		$PlayerCam.rotate_x(camPitch/camRotationMod)
		$PlayerCam.rotation.x = clamp($PlayerCam.rotation.x, camPitchBounds["min"], camPitchBounds["max"])
		$PlayerCam.rotation.y = 0
		$PlayerCam.rotation.z = 0
		spellSpawnerPos = $PlayerCam/SpellSpawner.global_position

func zoomCam(event : InputEventMouseButton) -> void:
	if (event.button_index == MOUSE_BUTTON_WHEEL_UP):
		spring_length -= 1
	elif (event.button_index == MOUSE_BUTTON_WHEEL_DOWN):
		spring_length += 1

func _input(event : InputEvent) -> void:
	if(!is_multiplayer_authority()):
		return
	$PlayerCam.make_current() #this is the worst but works so will keep for now
	if (event is InputEventMouseMotion):
		rotateCam(event)

	if (event is InputEventMouseButton):
		zoomCam(event)
func _process(_delta: float) -> void:
	$PlayerCam/SpellSpawner.global_position = spellSpawnerPos
