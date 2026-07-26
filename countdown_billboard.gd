extends MeshInstance3D
class_name CountdownBillboard

@onready var timer: Timer = $Timer
@onready var label: Label = get_node("SubViewport/Control/Panel/Label")
@export var texture: ViewportTexture = null
@export var size := 4.0
@export var auto_sync := true

func _ready():
	mesh = QuadMesh.new()
	mesh.size = Vector2(size, size)
	mesh.material = StandardMaterial3D.new()
	mesh.material.albedo_texture = texture
	mesh.material.albedo_texture.viewport_path = get_node("SubViewport").get_path()

	# if auto_sync:
		# Game.start_countdown.connect(func(__, time, ___):
			# timer.start(time)
		# )

	# Game.full_tick.connect(squish)

func update(num):
	label = get_node("SubViewport/Control/Panel/Label")
	var new_text = Util.display_num(num)
	if label.text != new_text:
		label.text = new_text
		squish()

# func _process(delta: float) -> void:
	# if auto_sync:
		# update(Util.display_num(timer.time_left))

func squish():
	Util.squish(label)
