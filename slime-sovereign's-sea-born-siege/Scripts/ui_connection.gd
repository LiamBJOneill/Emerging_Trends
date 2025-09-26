extends Control

func _on_btn_server_pressed() -> void:
	$"../".host = true

func _on_btn_client_pressed() -> void:
	$"../".host = false
