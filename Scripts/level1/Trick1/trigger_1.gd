extends Area2D

var triggered = false

func _on_body_entered(body: Node2D) -> void:
	print("111")
	await get_tree().create_timer(0.5).timeout
	triggered = true
