extends CharacterBody2D

@onready var aim: Polygon2D = $Aim
@onready var state_machine: StateMachine = $StateMachine



var dashed = false

func disable_movement():
	state_machine.enable_movement = false
	
func enable_movement():
	state_machine.enable_movement = true

func _process(delta: float) -> void:
	if dashed == true:
		aim.color = Color("da4c2a")
		
	else:
		aim.color = Color("1c9b53")
