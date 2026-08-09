extends Node

class_name State

var state_machine:StateMachine
@onready var player: CharacterBody2D = $"../.."


func Enter() -> void:
	pass
	
func Exit() -> void:
	pass
	
func update(delta:float) -> void:
	pass
	
func physics_update(delta:float) -> void:
	pass
	
	
func handle_input(Event:InputEvent) -> void:
	pass
