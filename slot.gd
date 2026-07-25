extends Interactable
class_name Slot

func _ready():
	Game.on_slot_success.connect(on_slot_success)

func on_interact():
	Game.on_slot_interact.emit()


func on_slot_success(item_type: StringName):
	print("inserted ", str(item_type))

	Game.start_countdown.emit(Game.images.get(item_type), 5, item_type)
