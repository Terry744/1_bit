extends CharacterBody2D

@onready var trigger: Area2D = $"../Trigger1"


func _physics_process(delta: float) -> void:
	if trigger.triggered:
		self.velocity.y += 50
	move_and_slide()
