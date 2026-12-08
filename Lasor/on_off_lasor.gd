extends Node

@onready var main: Node2D = $"../.."

@export_range(0,63,1) var start_position
@export var speed: float = 1

@onready var position: int = start_position
var last_position

var time: float = 0.0
var stage: int = 2

func _process(delta: float) -> void:
	if time < main.LASOR_SWITCH/speed:
		time += delta
		return
	time = 0.0
	
	if stage == 2:
		stage = 0
	else:
		stage += 1
