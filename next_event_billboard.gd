extends MeshInstance3D

@onready var rect: TextureRect = get_node("SubViewport/TextureRect")
@export var texture: ViewportTexture = null

func _ready():
	mesh = QuadMesh.new()
	mesh.size = Vector2(4, 4)
	mesh.material = StandardMaterial3D.new()
	mesh.material.albedo_texture = texture
	mesh.material.albedo_texture.viewport_path = get_node("SubViewport").get_path()

	Game.start_countdown.connect(func(img, __, ___):
		rect.texture = img
	)
