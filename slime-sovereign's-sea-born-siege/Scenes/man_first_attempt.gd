extends Node3D
var localPlayerColour : Color
func _ready() -> void:
	localPlayerColour = $"../../..".playerColour
	print(localPlayerColour)
	for c in self.get_children():
		c.mesh.surface_get_material(0).albedo_color = localPlayerColour


func _on_player_player_colour_change() -> void:
	pass
	#playerColour = $"../../..".playerColour
	#for c in self.get_children():
		#c.mesh.surface_get_material(0).albedo_color = playerColour
