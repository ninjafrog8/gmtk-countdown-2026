extends Area3D
class_name Item

@export var type: StringName
@export var image: Texture2D

var player = null
var mouse_shape_in := false
var player_nearby = false

func _ready():
	var sprite = $Sprite
	$"Sprite".texture = image
	sprite.pixel_size = 1.0 / image.get_width()
	Game.player_exists.connect(on_player)


func emit_item():
	Game.on_collect_item.emit(type)
	print("emitted collect item")

func on_player(player_: Player):
	player = player_
	if global_position.distance_to(player.global_position) < 1000:
		player_nearby = true
	else:
		player_nearby = false

func interacted():
	Game.start_countdown.emit(image, 5, type)
	print("connected signal")

	queue_free()


# func _process(delta):
# 	if Input.is_action_just_pressed("click"):
# 		if mouse_shape_in and player_nearby:
#
func _on_mouse_entered() -> void:
	mouse_shape_in = true
	print("mouse in")


func _on_mouse_exited() -> void:
	mouse_shape_in = false
	print("mouse out")
