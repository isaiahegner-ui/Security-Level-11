extends Control

var axis: int = 0

var left_held: bool = false
var right_held: bool = false
var button_held: bool = false

func left_down() -> void:
	left_held = true

func left_up() -> void:
	left_held = false

func right_down() -> void:
	right_held = true

func right_up() -> void:
	right_held = false

func button_down() -> void:
	button_held = true

func button_up() -> void:
	button_held = false

func _physics_process(_delta: float) -> void:
	axis = int(right_held) - int(left_held)
