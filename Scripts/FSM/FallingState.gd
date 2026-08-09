extends State

class_name FallingState

const AIR_SPEED = 100.0        # 空中最大水平速度
const AIR_ACCELERATION = 800.0 # 空中加速
const AIR_DECELERATION = 400.0 # 空中减速

func Enter() -> void:
	pass
	
func Exit() -> void:
	pass
	
func update(delta:float) -> void:
	var direction = Input.get_axis("left","right")
	if player.is_on_wall() and not player.is_on_floor():
		state_machine.change_state("wallslidedownstate")
	
	if player.is_on_floor():
		state_machine.change_state("runstate")
	if Input.is_action_just_pressed("dash") and player.dashed == false:
		state_machine.change_state("dashstate")

	
func physics_update(delta:float) -> void:
	var direction = Input.get_axis("left","right")
	if direction:
			player.velocity.x = move_toward(
			player.velocity.x,
			direction * AIR_SPEED,
			AIR_ACCELERATION * delta
		)
	else:
		player.velocity.x = move_toward(
		player.velocity.x,
		0,
		AIR_DECELERATION * delta)
	
	
func handle_input(Event:InputEvent) -> void:
	pass
