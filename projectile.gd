extends CharacterBody3D
class_name Projectile

var target: Vector3
var attacking = &"Player"
var speed: float = 100
var normal: Vector3
var has_init := false

@onready var audio : AudioStreamPlayer3D = $Audio
var impact = preload("res://assets/audio/laser1.ogg")

func _ready():
	pass

func init():
	normal = target - global_position
	normal = normal.normalized()
	has_init = true


func check_col(body):
	if body is Projectile or not has_init:
		return

	if body is Player:
		if attacking == &"Player":
			Game.die()
		else:
			return

	elif body is Enemy:
		if attacking == &"Enemy":


			var aud2 = audio.duplicate()
			get_tree().root.add_child(aud2)
			aud2.global_position = global_position
			Util.play_sound(aud2, load("res://assets/audio/zap1.ogg"))

			Game.freeze_frame(0.02)

			for i in range(1,5):
				var particles = load("res://burst_big.tscn").instantiate()
				particles.global_position = body.global_position + Vector3.UP * i

				get_tree().root.add_child(particles)

				var particles2 = load("res://burst_big_2.tscn").instantiate()
				particles2.global_position = body.global_position + Vector3.UP * i

				get_tree().root.add_child(particles2)

			body.queue_free()
		else:
			return

	# $Area3D.monitoring = false
	# $Area3D.monitorable = false
	#
	# set_physics_process(false)
	#
	# await Util.hide3d(self)

	var particles = load("res://gpu_particles_3d.tscn").instantiate()
	if $Area3D/MeshInstance3D.material_override:
		particles.material_override = $Area3D/MeshInstance3D.material_override

	get_tree().root.add_child(particles)
	particles.global_position = global_position

	remove_child(audio)
	get_tree().root.add_child(audio)
	audio.global_position = global_position
	# Util.play_sound(audio, impact)

	queue_free()
	return true

func _physics_process(delta: float) -> void:
	velocity = normal * speed
	look_at(target)
	move_and_slide()

	for i in range(get_slide_collision_count()):
		var col: KinematicCollision3D = get_slide_collision(i)
		for j in range(col.get_collision_count()):
			var body = col.get_collider(j)
			check_col(body)

func _on_area_3d_body_entered(body: Node3D) -> void:
	check_col(body)
