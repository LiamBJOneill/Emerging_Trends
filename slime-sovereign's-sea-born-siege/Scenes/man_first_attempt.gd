extends Node3D
var localPlayerColour : Color
func _ready() -> void:
	localPlayerColour = $"../../..".playerColour
	#print(localPlayerColour)
	for c in self.get_children():
		c.mesh.surface_get_material(0).albedo_color = localPlayerColour


func _on_player_player_colour_change() -> void:
	localPlayerColour = $"../../..".playerColour
	for c in self.get_children():
		c.mesh.surface_get_material(0).albedo_color = localPlayerColour

#@rpc("authority", "call_local")
func setColour(givenColour : Color) -> void:
	#if(multiplayer.get_remote_sender_id() == get_parent().get_parent().name.to_int()):
	localPlayerColour = givenColour#$"../../../../..".allPlayerColours[str(multiplayer.get_remote_sender_id())]
		
	for c in self.get_children():
		c.mesh.surface_get_material(0).albedo_color = localPlayerColour
