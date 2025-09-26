extends Node


#connection stuff
const IP_ADDRESS : String = "47.54.225.67"
const PORT : int = 36676

var peer : ENetMultiplayerPeer

func start_server() -> void:
	#portforeward in gadot
	var upnp = UPNP.new()
	upnp.discover()
	if (upnp.get_gateway() && upnp.get_gateway().is_valid_gateway()):
		upnp.add_port_mapping(PORT, PORT, "", "UDP")
	
	print(upnp.query_external_address())
	
	#end of Port foreward in godot
	
	peer = ENetMultiplayerPeer.new()
	peer.create_server(PORT)
	multiplayer.multiplayer_peer = peer

func start_client() -> void:
	peer = ENetMultiplayerPeer.new()
	peer.create_client(IP_ADDRESS, PORT)
	multiplayer.multiplayer_peer = peer
# end of connection stuff
