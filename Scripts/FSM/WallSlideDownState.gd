extends State

class_name WallSlideDownState

@onready var dash_state: DashState = $"../DashState"

const COYOTE_TIME = 0.5
var coyote_timer = 0

func Enter() -> void:
	coyote_timer = 0
	
func Exit() -> void:
	pass
	
func update(delta:float) -> void:
	if player.is_on_floor():
		state_machine.change_state("runstate")
	
	if Input.is_action_just_pressed("dash") and player.dashed == false:
		state_machine.change_state("dashstate")

	
	
	
func physics_update(delta:float) -> void:
	var direction = Input.get_axis("left","right")


		

#---------------------------------------------------------------------------------------------------	


	if Input.is_action_just_pressed("jump"):
		state_machine.change_state("walljumpstate")
	if not player.is_on_wall():
		state_machine.change_state("fallingstate")
	
		
#---------------------------------------------------------------------------------------------------
	if direction == -player.get_wall_normal().x and not dash_state.dashing:
		if player.velocity.y >= 40:
			player.velocity.y = 40
	elif direction == 0:
		state_machine.change_state("fallingstate")
	else:
		coyote_timer += delta
		if Input.is_action_just_pressed("jump") and coyote_timer<COYOTE_TIME:
			state_machine.change_state("walljumpstate")
				
		
		
		
	
func handle_input(Event:InputEvent) -> void:
	pass
