extends Node

const PORT : int = 36676

var peer : ENetMultiplayerPeer

func start_server() -> void:
	#portforeward in gadot
	var upnp = UPNP.new()
	upnp.discover()
	if (upnp.get_gateway() && upnp.get_gateway().is_valid_gateway()):
		upnp.add_port_mapping(PORT, PORT, "", "UDP",36676)
	print(upnp.query_external_address())
	#end of Port foreward in godot
	
	peer = ENetMultiplayerPeer.new()
	var error : Error
	error = peer.create_server(PORT)
	print(error)
	multiplayer.multiplayer_peer = peer

func start_client(ip : String) -> void:
	peer = ENetMultiplayerPeer.new()
	#peer.create_mesh(22)
	var error : Error
	error = peer.create_client(ip, PORT)
	print(error)
	#peer.add_user_signal("myColour", [Settings.playerColourChoice])
	if (error == 0):
		multiplayer.multiplayer_peer = peer
		
	else:
		print("Conction Error number "+ str(error)+ ": " + error_string(error))
