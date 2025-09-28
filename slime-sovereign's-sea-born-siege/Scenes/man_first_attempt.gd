extends Node3D
var playerColour : Color
func _ready() -> void:
	playerColour = $"../../..".playerColour
	for c in self.get_children():
		c.mesh.surface_get_material(0).albedo_color = playerColour


func _on_player_player_colour_change() -> void:
	playerColour = $"../../..".playerColour
	for c in self.get_children():
		c.mesh.surface_get_material(0).albedo_color = playerColour
