extends Node2D
class_name Grid

var grid = []
const TILESIZE = 50;
@onready var square: CanvasItem = $Square

@export_color_no_alpha var col1
@export_color_no_alpha var col2

func _ready():

	for y in range(10):
		var row = []
		for x in range(10):
			var new = square.duplicate()
			new.visible = true
			if (x + y) % 2 == 0:
				new.modulate = col1
			else:
				new.modulate = col2

			add_child(new)
			new.position = Vector2 (x * TILESIZE, y * TILESIZE)
			row.append(new)

		grid.append(row)

# func _process(delta):
# 	for y in range(10):
# 		for x in range(10):
# 			var val = grid[y][x]
#
# 			if val == 0:
