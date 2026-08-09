extends Polygon2D
@onready var player: CharacterBody2D = $".."
@onready var state_machine: StateMachine = $"../StateMachine"

var mouse_global_position:Vector2
var radius = 50.0

func _process(delta: float) -> void:
	if state_machine.enable_movement:
		mouse_global_position = (player.get_global_mouse_position()-player.global_position).normalized()
		self.position = mouse_global_position*radius
