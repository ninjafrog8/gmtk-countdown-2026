extends Node

var item_selected = null

@onready var timer: Timer = Timer.new()
@onready var tick_timer: Timer = Timer.new()

# var type = null

var slot_running = -1

var active_slot_ref = null

func _process(delta):
	Game.inventory_state.emit(item_selected)

func _ready():
	# current_level = levels.find(get_tree().current_scene)

	timer.one_shot = true
	timer.autostart = false

	tick_timer.one_shot = false

	timer.timeout.connect(func():
		Game.countdown_timeout.emit()
		Game.do_effect.emit(active_slot_ref.current_type)

		print("timeout")
		tick_timer.stop()
		Game.full_tick.emit()
		Game.start_slot.emit(slot_running + 1)
		# await get_tree().process_frame
	)
	tick_timer.timeout.connect(func():
		Game.full_tick.emit()
	)
	Game.start_countdown.connect(func(time, slot_ref):
		tick_timer.start(1.0)
		# type = _type
		active_slot_ref = slot_ref
		print("timer set for", time)
		timer.start(time)
	)
	Game.start_slot.connect(func(slot):
		slot_running = slot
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
	add_child(tick_timer)

	Game.on_collect_item.connect(on_select_item)
	Game.on_slot_interact.connect(on_slot_interact)

	
func on_select_item(type_):
	item_selected = type_
	Game.set_item_inventory.emit(item_selected)

func on_slot_interact(current, slot_position):
	if item_selected != null:
		Game.on_slot_success.emit(item_selected, slot_position)

		item_selected = current
		Game.set_item_inventory.emit(item_selected)
