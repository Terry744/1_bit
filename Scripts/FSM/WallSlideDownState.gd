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
	if player.is_on_floor() and not Input.is_action_pressed("grab"):
		state_machine.change_state("runstate")
	
	if Input.is_action_just_pressed("dash") and player.dashed == false:
		state_machine.change_state("dashstate")

	
	
	
func physics_update(delta:float) -> void:
	var direction = Input.get_axis("left","right")


		

#---------------------------------------------------------------------------------------------------	


	if Input.is_action_just_pressed("jump"):
		state_machine.change_state("walljumpstate")



			
#---------------------------------------------------------------------------------------------------
	if direction == -player.get_wall_normal().x and not dash_state.dashing:
		if player.velocity.y >= 40:
			player.velocity.y = 40
		
			
	elif not Input.is_action_pressed("grab"):
		state_machine.change_state("fallingstate")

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
