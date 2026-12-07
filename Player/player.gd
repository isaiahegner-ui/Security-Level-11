extends Node

@onready var main: Node2D = $".."

var position: int = 0
var time: float = 0.0

func _process(delta: float) -> void:
	if time < main.TIMER_AMOUNT:
		time += delta
		return
	time = 0.0
	var input = sign(Input.get_axis("Left", "Right"))
	position += input
	position = clamp(position, 0, 64)
