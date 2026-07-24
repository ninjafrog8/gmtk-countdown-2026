extends Area3D
class_name Projectile

var target: Vector3
var attacking = &"Player"
var speed: float = 70.0
var normal: Vector3

func _ready():
	pass

func init():
	normal = target - global_position
	normal = normal.normalized()

func _process(delta):
	global_position += normal * delta * speed
	look_at(target)


func _on_body_entered(body: Node3D) -> void:
	if body is Player and attacking == &"Player":
		get_tree().reload_current_scene.call_deferred()
	elif body is Enemy and attacking == &"Enemy":
		body.queue_free()

	queue_free()

