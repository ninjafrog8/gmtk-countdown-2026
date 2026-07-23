extends CharacterBody3D

var inputs = {
	"move_forward": Vector3.FORWARD,
	"move_back": Vector3.BACK,
	"move_right": Vector3.RIGHT,
	"move_left": Vector3.LEFT
}

const SPEED = 5
const GRAVITY = Vector3.DOWN * 10

func _physics_process(delta: float) -> void:
	velocity = GRAVITY
	for dir in inputs.keys():
		if Input.is_action_pressed(dir):
			velocity += inputs[dir] * SPEED 

	move_and_slide()
