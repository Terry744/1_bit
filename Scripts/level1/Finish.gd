extends Area2D
@onready var canvas_layer: CanvasLayer = $"../CanvasLayer"



func _on_body_entered(body: Node2D) -> void:
	canvas_layer.visible = true
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
