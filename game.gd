extends Node

signal change_level
signal on_collect_item(type)
signal do_effect(type)
signal on_slot_interact(slot_current)
signal on_slot_success(type)

signal start_countdown(image, time: float, type: StringName)

signal countdown_timeout
signal player_exists(player)
signal full_tick
signal set_item_inventory(type)

signal interactable(value)

var current_level = 2
@onready var levels = ["res://main.tscn", "res://level1.tscn"]

var player_ref = null

var images = {
	&"speed": preload("res://assets/chevrons-right.svg"),
	&"death": preload("res://assets/skull.svg"),
	&"jump": preload("res://assets/arrow-big-up-dash.svg"),
	&"shoot": preload("res://assets/bow-arrow.svg")
}

@onready var audio := AudioStreamPlayer3D.new()

var die_sound = preload("res://assets/audio/metalPot3.ogg")

func _ready():
	player_exists.connect(func(player): player_ref = player)
	add_child(audio)

func freeze_frame(duration: float) -> void:
	Engine.time_scale = 0.1

	var timer = get_tree().create_timer(duration)

	await timer.timeout
	Engine.time_scale = 1.0

func die():
	audio.stream = die_sound
	audio.play()
	get_tree().reload_current_scene.call_deferred()
