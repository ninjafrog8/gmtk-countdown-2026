extends Interactable
class_name Item

@export var type: StringName

func _ready():
	var sprite = $Sprite
	var image = Game.images.get(type)
	$"Sprite".texture = image
	# sprite.pixel_size = 1.0 / image.get_width()



func on_interact():
	Game.on_collect_item.emit(type)

	print("connected signal")

	queue_free()
