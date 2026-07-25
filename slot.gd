extends Interactable
class_name Slot

@onready var sprite = get_parent().get_node("Sprite")

func _ready():
	Game.on_slot_success.connect(on_slot_success)

func on_interact():
	Game.on_slot_interact.emit()


func on_slot_success(item_type: StringName):
	print("inserted ", str(item_type))

	var img = Game.images.get(item_type)
	sprite.texture = img
	await Game.full_tick
	Game.start_countdown.emit(img, 5, item_type)
