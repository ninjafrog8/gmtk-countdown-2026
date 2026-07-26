extends Node

signal change_level
signal on_collect_item(type)
signal do_effect(type)
signal on_slot_interact(slot_current, slot_position)
signal on_slot_success(type, slot_position)

signal start_countdown(time: float, slot_ref)

signal countdown_timeout
signal player_exists(player)
signal full_tick
signal set_item_inventory(type)

signal interactable(value)
signal start_slot(slot_position)

var current_level = 0
@onready var levels = ["res://main.tscn", "res://level1.tscn", "res://level_2.tscn", "res://level_3.tscn", "res://level_35.tscn", "res://level_4.tscn", "res://level_5.tscn"]

var player_ref = null

var images = {
	&"speed": preload("res://assets/chevrons-right.svg"),
	&"death": preload("res://assets/skull.svg"),
	&"jump": preload("res://assets/arrow-big-up-dash.svg"),
	&"shoot": preload("res://assets/bow-arrow.svg")
}

@onready var audio := AudioStreamPlayer3D.new()

var die_sound = preload("res://assets/audio/metalPot3.ogg")

var tick_sound = preload("res://assets/audio/impactMetal_heavy_002.ogg")

var success = preload("res://assets/audio/sucess1.mp3")

signal inventory_state(type)

var music := preload("res://player/music.tscn").instantiate()

func _ready():
	add_child(audio)
	add_child(music)
	player_exists.connect(func(player): 
		player_ref = player
		audio.global_position = player.global_position
		music.global_position = player.global_position
	)
	full_tick.connect(func():
		pass
		# if not audio.playing:
		#
		# 	audio.stream = tick_sound
		# 	audio.play()
	)

func freeze_frame(duration: float) -> void:
	Engine.time_scale = 0.1

	var timer = get_tree().create_timer(duration)

	await timer.timeout
	Engine.time_scale = 1.0

func die():
	Util.play_sound(audio, die_sound)
	get_tree().reload_current_scene.call_deferred()

func play_success():

	Util.play_sound(audio, success)
	audio.play()
