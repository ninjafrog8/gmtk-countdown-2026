extends Interactable
class_name Slot

@onready var sprite = get_parent().get_node("Sprite")
var current_type = null

@onready var Islot : SlotInterface = get_parent()

@onready var countdown: CountdownBillboard = get_parent().get_node("CountdownSign")

@onready var time_left = Islot.time
var running = false

func _ready():
	Game.on_slot_success.connect(on_slot_success)
	countdown.update(Islot.time)
	# label.text = str(Islot.time)
	#
	Game.full_tick.connect(update)
	Game.start_slot.connect(func(slot):
		if slot == Islot.slot_position:

			Game.start_countdown.emit(sprite.texture, Islot.time, current_type)
			running = true
	)

func on_interact():
	Game.on_slot_interact.emit(current_type)

func update():
	if running:
		if time_left == 0:
			running = false
			return
		time_left -= 1
		countdown.update(time_left)


func on_slot_success(item_type: StringName):
	print("inserted ", str(item_type))

	current_type = item_type
	var img = Game.images.get(item_type)
	sprite.texture = img
	# await Game.full_tick
	
	if Islot.slot_position == 0:
		Game.start_slot.emit(0)
