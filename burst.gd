extends GPUParticles3D
class_name Burst

func _ready():
	emitting = true

	var total_lifetime = lifetime + 0.5

	get_tree().create_timer(total_lifetime).timeout.connect(queue_free)
