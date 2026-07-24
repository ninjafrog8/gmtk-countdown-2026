extends MeshInstance3D

@onready var timer: Timer = $Timer
@onready var label: Label = get_node("SubViewport/Control/Label")
@export var texture: ViewportTexture = null

func _ready():
	mesh = QuadMesh.new()
	mesh.size = Vector2(4, 4)
	mesh.material = StandardMaterial3D.new()
	mesh.material.albedo_texture = texture
	mesh.material.albedo_texture.viewport_path = get_node("SubViewport").get_path()

	Game.start_countdown.connect(func(__, time, ___):
		timer.start(time)
	)

func _process(delta: float) -> void:

	label.text = str(timer.time_left).pad_decimals(2)
