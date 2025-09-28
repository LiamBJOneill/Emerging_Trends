extends Node3D
var playerColour = Settings.playerColourChoice
func _ready() -> void:
	for c in self.get_children():
		c.mesh.surface_get_material(0).albedo_color = playerColour
