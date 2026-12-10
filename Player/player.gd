extends Node

@onready var main: Node2D = $".."
@onready var controls: Control = $"../Controls"

var last_input: int = 0
var position: int = 0
var hiding: bool = false

var time: float = 0.0
var speed: float = 1.0

func _process(delta: float) -> void:
	if Input.is_action_pressed("Hide") or controls.button_held:
		hiding = true
		return
	else:
		hiding = false
	if Input.is_action_just_pressed("Right"):
		last_input = 1
	elif Input.is_action_just_pressed("Left"):
		last_input = -1
	if time < main.PLAYER_MOVE/speed:
		time += delta
		return
	time = 0.0
	var input = sign(Input.get_axis("Left", "Right") + controls.axis)
	if input == 0: input = last_input
	if hiding: return
	position += input
	position = clamp(position, 0, 63)
	last_input = 0
