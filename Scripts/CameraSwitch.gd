extends Area2D

@export var zoom=Vector2(1,1)
@export var cam_position:Vector2
@export var camera:Camera2D
@export var camera_level:String
@onready var player: CharacterBody2D = $"../../Player"


func _on_body_entered(body: Node2D) -> void:
	
	
	if camera_level != player.player_level:
		var tween = create_tween()
		tween.parallel().tween_property(camera,"position",cam_position,1.5)
		tween.parallel().tween_property(camera,"zoom",zoom,1.5)
		player.disable_movement()
		await tween.finished
		player.enable_movement()
		player.player_level = camera_level
