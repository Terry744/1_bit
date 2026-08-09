extends Area2D

var player: CharacterBody2D



func _ready():
	var root = get_tree().current_scene
	player = root.get_node("Player")
	if player == null:
		print("没有找到 Player")
	else:
		print("找到 Player:", player.name)
@export var spawn:Area2D





func _on_body_entered(body: Node2D) -> void:
	print("player:", player)
	print("spawn:", spawn)
	player.position = spawn.position
