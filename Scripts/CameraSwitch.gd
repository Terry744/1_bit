extends Area2D

@export var zoom:Vector2
@export var cam_position:Vector2
@export var camera:Camera2D

@onready var player: CharacterBody2D = $"../Player"



func _on_body_entered(body: Node2D) -> void:
	var tween = create_tween()
	tween.tween_property(camera,"position",cam_position,1.5)
	player.disable_movement()
	
