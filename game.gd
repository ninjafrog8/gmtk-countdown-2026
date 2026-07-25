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

var current_level = 2
@onready var levels = ["res://main.tscn", "res://level1.tscn"]

var images = {
	&"speed": preload("res://assets/speed.png"),
	&"death": preload("res://assets/death.svg"),
	&"jump": preload("res://assets/jump.png"),
	&"shoot": preload("res://assets/icon.svg")
}
