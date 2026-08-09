extends State

class_name WallClimbState


const COYOTE_TIME = 0.5
var coyote_timer = 0

func Enter() -> void:
	coyote_timer = 0
	
func Exit() -> void:
	pass
	
func update(delta:float) -> void:
	pass
	
func physics_update(delta:float) -> void:
	
	var direction = Input.get_axis("left","right")
	player.velocity.x = 0
	if Input.is_action_pressed("climb"):
		player.velocity.y = -40
	if not Input.is_action_pressed("grab"):
		state_machine.change_state("FallingState")
	if direction == -player.get_wall_normal() and not player.is_on_floor():
		state_machine.change_state("wallslidedownstate")
	
	if Input.is_action_just_pressed("jump"):
		state_machine.change_state("walljumpstate")
	
	if Input.is_action_just_pressed("dash"):
		state_machine.change_state("dashstate")
	
	if  direction == player.get_wall_normal().x:
		coyote_timer += delta
		if coyote_timer < COYOTE_TIME and Input.is_action_just_pressed("jump"):
			state_machine.change_state("walljumpstate")
		else:
			player.velocity.x +=50
			await get_tree().create_timer(0.01).timeout
			state_machine.change_state("fallingstate")
		
	
func handle_input(Event:InputEvent) -> void:
	pass
