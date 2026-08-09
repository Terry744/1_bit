extends Area2D

var jump_dir = global_transform.y * -1


func _on_body_entered(body: Node2D) -> void:
	$Unreleased.visible = false
	$Released.visible = true
	body.velocity = Vector2(0,-650)
	
	await get_tree().create_timer(0.5).timeout
	$Unreleased.visible = true
	$Released.visible = false
