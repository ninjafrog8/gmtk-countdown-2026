extends MeshInstance3D

@onready var timer: Timer = $Timer
@onready var label: Label = get_node("SubViewport/Control/Label")
@export var texture: ViewportTexture = null
@export var size := 4
@export var auto_sync := true

func _ready():
	mesh = QuadMesh.new()
	mesh.size = Vector2(size, size)
	mesh.material = StandardMaterial3D.new()
	mesh.material.albedo_texture = texture
	mesh.material.albedo_texture.viewport_path = get_node("SubViewport").get_path()

	if auto_sync:
		Game.start_countdown.connect(func(__, time, ___):
			timer.start(time)
		)

	Game.full_tick.connect(squish)

func update(string):
	label.text = string

func _process(delta: float) -> void:
	if auto_sync:
		update(str(timer.time_left).pad_decimals(0))

func squish():
	Util.squish(label)
