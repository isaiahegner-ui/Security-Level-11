extends Node2D

@onready var player: Node = $Player
@onready var caught: AudioStreamPlayer = $Caught
@onready var level_up: AudioStreamPlayer = $LevelUp
var level_node: Node

const NUM_LEDS = 64
const LED_SIZE = Vector2(14, 49)

const COLOR_OFF = Color(0.12, 0.13, 0.18)
const COLOR_PLAYER = Color(1.5, 1.5, 1.5)
const COLOR_PLAYER_HIDE = Color(0.35, 0.4, 0.5)
const COLOR_LASER = Color(1.8, 0.15, 0.3)
const COLOR_WARN = Color(0.6, 0.1, 0.2)

const PLAYER_MOVE: float = 0.2
const LASOR_MOVE: float = 0.1
const LASOR_SWITCH: float = 0.8

var level: int = 11
var dead: bool = false

@onready var led_container: HBoxContainer = $PanelContainer/LEDContainer

var leds: Array[ColorRect] = []

func _ready() -> void:
	spawn_level()
	for i in range(NUM_LEDS):
		var led = ColorRect.new()
		led.custom_minimum_size = LED_SIZE
		led.color = COLOR_OFF
		led_container.add_child(led)
		leds.append(led)

func spawn_level():
	if level == 11 or level < 7:
		player.speed = 1.0
	else:
		player.speed = 1.5
	if level == 2:
		$Controls/Label.text = "Remember the Patterns"
	elif level != 1:
		$Controls/Label.text = "Security Level: %d" % level
	var level_path: String = "res://Level/level_%d.tscn" % level
	if ResourceLoader.exists(level_path):
		var first_level = load(level_path).instantiate()
		add_child(first_level)
		if level_node: level_node.queue_free()
		level_node = first_level
	else:
		get_tree().change_scene_to_file("res://Level/finish.tscn")

func _process(_delta: float) -> void:
	if dead: return
	for led in leds:
		led.color = COLOR_OFF
	for lasor in level_node.get_children():
		if lasor.last_position is int:
			leds[lasor.last_position].color = COLOR_LASER
		if lasor.stage == 2:
			leds[lasor.position].color = COLOR_LASER
		elif lasor.stage == 1 and leds[lasor.position].color != COLOR_LASER:
			leds[lasor.position].color = COLOR_WARN
	if player.position == 63:
		level_up.play()
		player.position = 0
		level += 1
		spawn_level()
	var player_led: ColorRect = leds[player.position]
	if player.hiding:
		if player_led.color != COLOR_OFF:
			player_led.color = player_led.color.lerp(COLOR_PLAYER_HIDE, 0.75)
		else:
			player_led.color = COLOR_PLAYER_HIDE
	else:
		if player_led.color == COLOR_LASER:
			kill_player(player_led)
		else:
			player_led.color = COLOR_PLAYER

func kill_player(player_led: ColorRect):
	caught.play()
	dead = true
	player_led.color = COLOR_LASER
	var explosion = CPUParticles2D.new()
	explosion.emitting = true
	explosion.one_shot = true
	explosion.explosiveness = 1
	explosion.position = player_led.global_position + LED_SIZE/2
	explosion.emission_shape = CPUParticles2D.EMISSION_SHAPE_RECTANGLE
	explosion.direction = Vector2(0,-1)
	explosion.initial_velocity_min = 100
	explosion.initial_velocity_max = 200
	explosion.spread = 40
	explosion.gravity.y = 350
	explosion.scale_amount_min = 7
	add_child(explosion)
	await get_tree().create_timer(1).timeout
	dead = false
	player.position = 0
