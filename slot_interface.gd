extends StaticBody3D
class_name SlotInterface

@export var slot_position = 0
@export var time := 5
@export var start_type = false
@export var init_type: StringName

func _ready():
	if start_type:
		Game.on_slot_success.emit.call_deferred(init_type, slot_position)
