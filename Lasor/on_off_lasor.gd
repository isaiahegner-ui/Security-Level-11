extends Node

@onready var main: Node2D = $"../.."

@export_range(0,63,1) var start_position

@onready var position: int = start_position
var last_position

var time: float = 0.0
var on: bool = false

func _process(delta: float) -> void:
	if time < main.LASOR_SWITCH:
		time += delta
		return
	time = 0.0
	
	on = !on
