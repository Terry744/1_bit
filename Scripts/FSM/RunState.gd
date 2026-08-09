extends State

class_name RunState

const SPEED = 100.0
const ACCELERATION = 1200.0
const DECELERATION = 800.0




func Enter() -> void:
	player.dashed = false
	
func Exit() -> void:
	pass
	
func update(delta:float) -> void:
	if Input.is_action_just_pressed("dash") and player.dashed == false:
		state_machine.change_state("dashstate")

	
func physics_update(delta:float) -> void:
	
	var direction := Input.get_axis("left", "right")
	
	

	
	if not player.is_on_floor():
		state_machine.change_state("FallingState")
	
	if direction:
			player.velocity.x = move_toward(
			player.velocity.x,
			direction * SPEED,
			ACCELERATION * delta
		)
	else:
		player.velocity.x = move_toward(
		player.velocity.x,
		0,
		DECELERATION * delta)
	
	
func handle_input(Event:InputEvent) -> void:
	if Input.is_action_pressed("jump"):
		state_machine.change_state("jumpstate")
