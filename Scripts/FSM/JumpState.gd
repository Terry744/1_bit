extends State

class_name JumpState

const JUMP_VELOCITY = -300
const SPEED = 100.0
const ACCELERATION = 1200.0
const DECELERATION = 800.0
func Enter() -> void:
	pass
	
func Exit() -> void:
	pass
	
func update(delta:float) -> void:
	if player.is_on_wall_only() and player.velocity.y>0 and -Input.get_axis("left", "right") == player.get_wall_normal().x:
		state_machine.change_state("wallslidedownstate")
	if Input.is_action_just_pressed("dash") and player.dashed == false:
		state_machine.change_state("dashstate")

func physics_update(delta:float) -> void:
	
	var direction = Input.get_axis("left","right")
	if Input.is_action_just_pressed("jump") and player.is_on_floor():
		player.velocity.y = JUMP_VELOCITY
		
	
	elif player.is_on_floor():
		state_machine.change_state("runstate")
		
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
	pass
