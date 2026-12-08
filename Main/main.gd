extends Node2D

@onready var player: Node = $Player
@onready var lasors: Node = $Lasors

const NUM_LEDS = 64
const LED_SIZE = Vector2(14, 49)

const COLOR_OFF = Color(0.12, 0.13, 0.18)
const COLOR_PLAYER = Color(1.5, 1.5, 1.5)
const COLOR_PLAYER_HIDE = Color(0.35, 0.4, 0.5)
const COLOR_LASER = Color(1.8, 0.15, 0.3)
const COLOR_WARN = Color(0.6, 0.1, 0.2)

const PLAYER_MOVE: float = 0.2
const LASOR_MOVE: float = 0.1
const LASOR_SWITCH: float = 1.5

var dead: bool = false

@onready var led_container: HBoxContainer = $PanelContainer/LEDContainer

var leds: Array[ColorRect] = []

func _ready() -> void:
	for i in range(NUM_LEDS):
		var led = ColorRect.new()
		led.custom_minimum_size = LED_SIZE
		led.color = COLOR_OFF
		led_container.add_child(led)
		leds.append(led)

func _physics_process(_delta: float) -> void:
	if dead: return
	for led in leds:
		led.color = COLOR_OFF
	for lasor in lasors.get_children():
		if lasor.last_position is int:
			leds[lasor.last_position].color = COLOR_LASER
		if lasor.on == true:
			leds[lasor.position].color = COLOR_LASER
		else:
			leds[lasor.position].color = COLOR_WARN
	var player_led: ColorRect = leds[player.position]
	if player.hiding:
		player_led.color = COLOR_PLAYER_HIDE
	else:
		if player_led.color == COLOR_LASER:
			kill_player(player_led)
		else:
			player_led.color = COLOR_PLAYER

func kill_player(player_led: ColorRect):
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
