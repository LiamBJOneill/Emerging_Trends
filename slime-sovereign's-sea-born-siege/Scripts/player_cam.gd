extends SpringArm3D

var camYaw : float
var camPitch : float
var localLameCam : bool = false
const camPitchBounds : Dictionary = {"max" : PI * 13/16, "min" : -3 * PI/8} # make dependant on zoom later
const camRotationMod : float = 100 # need to make dependant on screen size or something later


func _ready() -> void:
	localLameCam = Settings.lameCam

func rotateCam(event : InputEventMouseMotion) -> void:
		camYaw = event.relative[0]
		camPitch = event.relative[1]
		if (localLameCam):
			$PlayerCam.rotate_x(-camPitch/camRotationMod)
			rotate_y(-camYaw/camRotationMod)
		else:
			$PlayerCam.rotate_x(camPitch/camRotationMod)
			rotate_y(camYaw/camRotationMod)
		$PlayerCam.rotation.x = clamp($PlayerCam.rotation.x, camPitchBounds["min"], camPitchBounds["max"])
		$PlayerCam.rotation.y = 0
		$PlayerCam.rotation.z = 0

func zoomCam(_event : InputEventMouseButton) -> void:
	return
	#zoom cancelled
	#if (event.button_index == MOUSE_BUTTON_WHEEL_UP):
		#spring_length -= 1
	#elif (event.button_index == MOUSE_BUTTON_WHEEL_DOWN):
		#spring_length += 1

func _input(event : InputEvent) -> void:
	if(!is_multiplayer_authority()):
		return
	$PlayerCam.make_current() #this is the worst but works so will keep for now
	if (event is InputEventMouseMotion):
		rotateCam(event)

	if (event is InputEventMouseButton):
		zoomCam(event)
