extends Node2D

@onready var player: Node = $Player

const NUM_LEDS = 64
const LED_SIZE = Vector2(14, 48)

const COLOR_OFF = Color(0.12, 0.13, 0.18)
const COLOR_PLAYER = Color(1.5, 1.5, 1.5)
const COLOR_PLAYER_HIDE = Color(0.35, 0.4, 0.5)
const COLOR_LASER = Color(1.8, 0.15, 0.3)
const COLOR_WARN = Color(0.6, 0.1, 0.2)

const TIMER_AMOUNT: float = 0.2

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
	for led in leds:
		led.color = COLOR_OFF
	leds[player.position].color = COLOR_PLAYER
