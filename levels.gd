extends Node

var item_selected = null

func _ready():
	Game.on_collect_item.connect(on_select_item)
	Game.on_slot_interact.connect(on_slot_interact)

	match Game.current_level:
		0:
			Game.countdown.call_deferred(&"death", 20)
		1:
			Game.countdown.call_deferred(&"jump", 5)
		2:
			pass
			# Game.countdown.call_deferred(&"shoot", 10)

	
func on_select_item(type):
	item_selected = type

func on_slot_interact(current):
	if item_selected != null:
		Game.on_slot_success.emit(item_selected)

		item_selected = current
