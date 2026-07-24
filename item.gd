extends Area3D
class_name Item

@export var type: StringName
@export var image: Texture2D

func _ready():
	var sprite = $Sprite
	$"Sprite".texture = image
	sprite.pixel_size = 1.0 / image.get_width()



func _on_area_3d_body_entered(body: Node3D) -> void:
	if body is Player:
		Game.on_collect_item.emit(type)

		Game.countdown_image.emit(image)
		Game.countdown_set.emit(10)

		queue_free()
