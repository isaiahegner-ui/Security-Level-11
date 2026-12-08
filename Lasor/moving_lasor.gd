extends Node

@onready var main: Node2D = $"../.."

@export_range(0,63,1) var start_position
@export_range(0,32,1) var move_range

@onready var position: int = start_position
@onready var last_position: int = start_position

@export var right: bool
@export var speed: float = 1

var time: float = 0.0
var stage: int = 2

func _ready() -> void:
	if start_position + move_range > 63:
		move_range = 63 - start_position
	elif start_position - move_range < 0:
		move_range = start_position

func _process(delta: float) -> void:
	if time < main.LASOR_MOVE/speed:
		time += delta
		return
	time = 0.0
	last_position = position
	if !right:
		if position <= start_position - move_range:
			right = true
		else:
			position -= 1
	else:
		if position >= start_position + move_range:
			right = false
		else:
			position += 1
