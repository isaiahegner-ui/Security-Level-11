extends Node

@onready var main: Node2D = $".."
@onready var controls: Control = $"../Controls"

var position: int = 0
var hiding: bool = false

var time: float = 0.0

func _process(delta: float) -> void:
	if Input.is_action_pressed("Hide") or controls.button_held:
		hiding = true
	else:
		hiding = false
	if time < main.PLAYER_MOVE:
		time += delta
		return
	time = 0.0
	if hiding: return
	var input = sign(Input.get_axis("Left", "Right") + controls.axis)
	position += input
	position = clamp(position, 0, 63)
