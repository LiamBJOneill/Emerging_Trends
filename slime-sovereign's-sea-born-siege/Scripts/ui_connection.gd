extends Control

func _on_btn_server_pressed() -> void:
	#$Connection_Container/btnServer.set_disabled(true)
	$"../".host = true
	#Connect.start_server()

func _on_btn_client_pressed() -> void:
	#$Connection_Container/btnClient.set_disabled(true)
	$"../".host = false
	#Connect.start_client()
