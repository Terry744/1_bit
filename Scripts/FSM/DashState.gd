extends State

class_name DashState

const DASH_SPEED = 600.0
const DASH_TIME = 0.15
const DASH_END_SPEED = 200


var dashing = false
var dash_timer: float = 0.0
var mouse_global_position:Vector2


func Enter() -> void:
	dashing = true
	player.dashed = true
	mouse_global_position = (player.get_global_mouse_position()-player.global_position).normalized()
	player.velocity = DASH_SPEED*mouse_global_position
	print(str(player.velocity))
	dash_timer = DASH_TIME
	pass
	
func Exit() -> void:
	pass
	
func update(delta:float) -> void:
	
	pass
	
func physics_update(delta:float) -> void:
	if dash_timer > 0:
		dash_timer -= delta
		
		player.velocity = mouse_global_position * DASH_SPEED

	else:
		# Dash结束，保留一点速度
		player.velocity = mouse_global_position * DASH_END_SPEED
		dashing = false
		state_machine.change_state("fallingstate")

		
		
	
	
	
func handle_input(Event:InputEvent) -> void:
	pass
