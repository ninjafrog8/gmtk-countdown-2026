extends Node

signal change_level
signal on_collect_item(type)

signal countdown_image(image)
signal countdown_set(value)

var current_level = 0
@onready var levels = ["res://main.tscn", "res://cube.tscn"]


func _ready():
	change_level.connect(func (): 
		current_level += 1
		var level
		if current_level < levels.size():
			level = levels[current_level]
		else:
			level = "res://endgame.tscn"
		get_tree().change_scene_to_file.call_deferred(level)
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	)
