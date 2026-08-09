extends Area2D

@export var trigger:Area2D



func _on_body_entered(body: Node2D) -> void:
	body.disable_movement()
	get_tree().reload_current_scene()
