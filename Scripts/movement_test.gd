extends Node2D

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("debug_retry"):
		get_tree().reload_current_scene()
