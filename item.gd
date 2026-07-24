extends Area3D
class_name Item

@export var type: StringName
@export var image: Texture2D

func _ready():
	var sprite = $Sprite
	$"Sprite".texture = image
	sprite.pixel_size = 1.0 / image.get_width()


func emit_item():
	Game.on_collect_item.emit(type)
	print("emitted collect item")


func _on_area_3d_body_entered(body: Node3D) -> void:
	if body is Player:
		Game.start_countdown.emit(image, 5, type)
		print("connected signal")

		queue_free()
