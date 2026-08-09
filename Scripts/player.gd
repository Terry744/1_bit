extends CharacterBody2D

@onready var aim: Polygon2D = $Aim
@onready var state_machine: StateMachine = $StateMachine
@onready var pause: CanvasLayer = $Pause


var player_level="level_1_1"
var dashed = false



func disable_movement():
	state_machine.enable_movement = false
	
func enable_movement():
	state_machine.enable_movement = true

func _process(delta: float) -> void:
	
	if Input.is_action_just_pressed("escape"):
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
		disable_movement()
		pause.visible = true
		
		
	
	
	if dashed == true:
		aim.color = Color("da4c2a")
		
	else:
		aim.color = Color("1c9b53")


func _on_quit_pressed() -> void:
	get_tree().quit()
	
func bounce(direction: Vector2, power: float):
	state_machine.bounce(direction,power)



func _on_resume_pressed() -> void:
	Input.set_mouse_mode(Input.MOUSE_MODE_HIDDEN)
	pause.visible = false
	enable_movement()
