extends Node3D
var localPlayerColour : Color
func _ready() -> void:
	localPlayerColour = $"../../..".playerColour
	for c in self.get_children():
		c.mesh.surface_get_material(0).albedo_color = localPlayerColour

func _on_player_player_colour_change() -> void:
	localPlayerColour = $"../../..".playerColour
	for c in self.get_children():
		c.mesh.surface_get_material(0).albedo_color = localPlayerColour

@rpc("any_peer", "call_local")
func setColour(givenColour : Color) -> void:
	localPlayerColour = givenColour
		
	for c in self.get_children():
		c.mesh.surface_get_material(0).albedo_color = localPlayerColour
