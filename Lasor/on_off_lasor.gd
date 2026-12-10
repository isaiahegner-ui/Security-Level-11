extends Node

@onready var main: Node2D = $"../.."

@onready var warn: AudioStreamPlayer = $"../../Warn"
@onready var lasor: AudioStreamPlayer = $"../../Lasor"

@export_range(0,63,1) var start_position
@export var speed: float = 1

@onready var position: int = start_position
var last_position

var time: float = 0.0
var stage: int = 2

func _process(delta: float) -> void:
	time += delta
	if time < main.LASOR_SWITCH/speed: return
	time -= main.LASOR_SWITCH/speed
	
	match stage:
		2: stage = 0
		0:
			stage += 1
			if !warn.playing:
				warn.play()
		1:
			stage += 1
			if !lasor.playing:
				lasor.play()
