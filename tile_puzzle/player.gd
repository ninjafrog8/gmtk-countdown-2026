extends Sprite2D

@export var world: Grid

@onready var size = world.TILESIZE * 0.8

var inputs = {
	"move_up": Vector2.UP,
	"move_down": Vector2.DOWN,
	"move_right": Vector2.RIGHT,
	"move_left": Vector2.LEFT
}

func _ready():
	global_position = world.global_position

func _unhandled_input(event: InputEvent) -> void:
	for dir in inputs.keys():
		if event.is_action_pressed(dir):
			var v = inputs[dir] * world.TILESIZE
			position += v
			var tween = create_tween()
			tween.tween_property(self, "scale", Vector2(0.5, 0.5) * size, 0.05)
			tween.tween_property(self, "scale", Vector2(1, 1) * size, 0.05)


	
