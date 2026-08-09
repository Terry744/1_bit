extends State

class_name WallJumpState


var direction:int
func Enter() -> void:
	player.velocity = Vector2(150*direction, -300)
	await get_tree().create_timer(0.01).timeout
	

	state_machine.change_state("fallingstate")
func Exit() -> void:
	pass
	
func update(delta:float) -> void:
	if Input.is_action_just_pressed("dash") and player.dashed == false:
		state_machine.change_state("dashstate")

	direction = player.get_wall_normal().x
	
	pass
	
func physics_update(delta:float) -> void:
	pass
	
	
func handle_input(Event:InputEvent) -> void:
	pass
