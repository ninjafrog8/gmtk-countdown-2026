extends Area3D
class_name Projectile

var target: Vector3
var attacking = &"Player"
var speed: float = 70.0
var normal: Vector3
var has_init := false

func _ready():
	pass

func init():
	normal = target - global_position
	normal = normal.normalized()
	has_init = true

func _process(delta):
	global_position += normal * delta * speed
	look_at(target)


func _on_body_entered(body: Node3D) -> void:
	if body is Projectile or not has_init:
		return

	if body is Player:
		if attacking == &"Player":
			get_tree().reload_current_scene.call_deferred()
		else:
			return

	elif body is Enemy:
		if attacking == &"Enemy":
			body.queue_free()
		else:
			return

	queue_free()
