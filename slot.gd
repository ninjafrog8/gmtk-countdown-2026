extends Interactable
class_name Slot

@onready var sprite = get_parent().get_node("Sprite")
var current_type = null

@onready var Islot : SlotInterface = get_parent()

@onready var countdown: CountdownBillboard = get_parent().get_node("CountdownSign")

@onready var time_left = Islot.time
var running = false

var blue = preload("res://surface_color.tres")

var dead = preload("res://blue.tres")

func _ready():
	Game.on_slot_success.connect(on_slot_success)
	countdown.update(Islot.time)
	# label.text = str(Islot.time)
	#
	Game.full_tick.connect(update)
	Game.start_slot.connect(func(slot):
		if slot == Islot.slot_position:
			if Islot.slot_position != 0:
				Islot.time += 1
				time_left += 1

			Game.start_countdown.emit(Islot.time, self)
			running = true
	)

func on_interact():
	if time_left > 0:
		Game.on_slot_interact.emit(current_type, Islot.slot_position)

func _process(delta):
	get_parent().get_node("MeshInstance3D").material_override = dead if running else blue

		

func update():
	if running:
		time_left -= 1
		countdown.update(time_left)

		if time_left == 0:
			running = false
			enabled = false
			sprite.texture = null
			await get_tree().create_timer(0.2).timeout
			current_type = null
			return


func on_slot_success(item_type: StringName, slot_position):
	if slot_position == Islot.slot_position:
		print("inserted ", str(item_type))

		current_type = item_type
		var img = Game.images.get(item_type)
		sprite.texture = img
		# await Game.full_tick
		
		if Islot.slot_position == 0:
			Game.start_slot.emit(0)
