extends MeshInstance3D

@onready var rect: TextureRect = $SubViewport/TextureRect

func _ready():
	Game.countdown_image.connect(func(img):
		rect.texture = img
	)
