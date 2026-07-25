extends Node

var item_selected = null

@onready var timer: Timer = Timer.new()

var type = null

func countdown(type_, seconds):
	Game.start_countdown.emit(Game.images[type_], seconds, type_)

func _ready():
	# current_level = levels.find(get_tree().current_scene)

	timer.one_shot = true
	timer.autostart = false

	timer.timeout.connect(func():
		Game.countdown_timeout.emit()
		Game.do_effect.emit(type)

		print("timeout")
	)
	Game.start_countdown.connect(func(_image, time, _type):
		type = _type
		print("timer set for", time)
		timer.start(time)
	)

	Game.change_level.connect(func (): 
		Game.current_level += 1

		var level
		if Game.current_level < Game.levels.size():
			level = Game.levels[Game.current_level]
		else:
			level = "res://endgame.tscn"
		get_tree().change_scene_to_file.call_deferred(level)
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	)

	add_child(timer)

	Game.on_collect_item.connect(on_select_item)
	Game.on_slot_interact.connect(on_slot_interact)

	match Game.current_level:
		0:
			pass
			# Game.countdown.call_deferred(&"death", 20)
		1:
			pass
			# Game.countdown.call_deferred(&"jump", 5)
		2:
			pass
			# Game.countdown.call_deferred(&"shoot", 10)

	
func on_select_item(type_):
	item_selected = type_
	Game.set_item_inventory.emit(item_selected)

func on_slot_interact(current):
	if item_selected != null:
		Game.on_slot_success.emit(item_selected)

		item_selected = current
		Game.set_item_inventory.emit(item_selected)
