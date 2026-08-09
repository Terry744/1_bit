extends Node

class_name StateMachine


@export var initial_state:State
@onready var player: CharacterBody2D = $".."
@onready var label: Label = $"../Label"


var enable_movement = true
var current_state : State
var state:Dictionary={}


	
func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_HIDDEN
	for child in get_children():
		if child is State:
			state[child.name.to_lower()] = child
			child.state_machine = self
			
	if initial_state:
		change_state(initial_state.name.to_lower())
			

	
func _process(delta: float) -> void:
	label.text = str(current_state)
	if enable_movement:
		if current_state:
			current_state.update(delta)
	
func _physics_process(delta: float) -> void:
	
	if enable_movement:
		
		if not player.is_on_floor():
			player.velocity += player.get_gravity()* delta
		if current_state:
			current_state.physics_update(delta)
			
			
		player.move_and_slide()	
		
	
	
func _input(event: InputEvent) -> void:
	if enable_movement:
		if current_state:
			current_state.handle_input(event)

	
func change_state(new_state:String)->void:
	if enable_movement:
		
		if current_state:
			current_state.Exit()
	
		current_state = state.get(new_state.to_lower())

		if current_state:
			current_state.Enter()
		

		
