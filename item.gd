extends Interactable
class_name Item

@export var type: StringName
@export var image: Texture2D

func _ready():
	var sprite = $Sprite
	$"Sprite".texture = image
	sprite.pixel_size = 1.0 / image.get_width()



func on_interact():
	Game.on_collect_item.emit(type)

	print("connected signal")

	queue_free()
