extends CharacterBody3D
class_name Player


const SPEED = 17
const MAX_SPEED = 30
var max_speed = MAX_SPEED
const GRAVITY = 80
const JUMP_SPEED = 30

# const mouse_sensitivity = 0.002
const mouse_sensitivity = 0.01

var wall_col_data: Vector3 = Vector3.ZERO
var last_on_floor_or_wall = "wall"
@onready var coyote_time: Timer = $CoyoteTime
@onready var jump_buffer: Timer = $JumpBuffer
@onready var disable_input: Timer = $DisableInput

@onready var proj: Projectile = $Projectile

var actually_jumping = false
@onready var blue = preload("res://blue.tres")

func _ready():
	proj.attacking = &"Enemy"
	var s : MeshInstance3D = proj.get_node("Area3D/MeshInstance3D")
	s.material_override = blue
	var r: CapsuleShape3D = proj.get_node("CollisionShape3D").shape
	r.radius = 0.3
	velocity.y = -GRAVITY
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

	Game.on_collect_item.connect(on_collect_item)

func is_jump_buffer_active():
	return not jump_buffer.is_stopped()

func is_input_allowed():
	return disable_input.is_stopped()

func is_coyote_time_active(type):
	return not coyote_time.is_stopped() and (last_on_floor_or_wall == type or last_on_floor_or_wall == "any")

func _process(delta):
	Game.player_exists.emit(self)

	if Input.is_action_just_pressed("interact"):
		var ray: RayCast3D = $Camera3D/RayCast3D
		if ray.get_collider() is Item:
			ray.get_collider().interacted()
		


func _physics_process(delta: float) -> void:
	if is_on_floor():
		last_on_floor_or_wall = "floor"
		velocity.y = max(0, velocity.y)

		actually_jumping = false
		coyote_time.start(0.1)
	elif is_on_wall():
		if velocity.y < -3:
			velocity.y = -3
		last_on_floor_or_wall = "wall"
		wall_col_data = get_wall_normal()

		actually_jumping = false
		coyote_time.start(0.25)

	if Input.is_action_just_pressed("jump"):
		jump_buffer.start(0.1)

	if not is_on_floor(): 
		if velocity.y > 0 and Input.is_action_just_released("jump") and actually_jumping == true:
			actually_jumping = false
			velocity.y *= 0.5
		velocity.y -= GRAVITY * delta

	if is_coyote_time_active("floor") and is_jump_buffer_active() and is_input_allowed():
		coyote_time.stop()
		jump_buffer.stop()
		velocity.y = JUMP_SPEED
		actually_jumping = true

	elif is_coyote_time_active("wall") and is_jump_buffer_active() and is_input_allowed():
		coyote_time.stop()
		jump_buffer.stop()
		velocity = (wall_col_data + Vector3.UP * 0.5).normalized() * JUMP_SPEED 
		actually_jumping = true
		disable_input.start(0.1)


	var speed = SPEED
	if Input.is_action_pressed("run"): 
		speed = max_speed

	if is_input_allowed():
		var input = Input.get_vector("move_left", "move_right", "move_forward", "move_back")
		var movement_dir = transform.basis * Vector3(input.x, 0, input.y)
		var lerp_speed = 0.3 if is_on_floor() or is_on_wall() else 0.1
		velocity.x = lerp(velocity.x, movement_dir.x * speed, lerp_speed)
		velocity.z = lerp(velocity.z, movement_dir.z * speed, lerp_speed)

	move_and_slide()

func _notification(what: int) -> void:
	if what == NOTIFICATION_APPLICATION_FOCUS_OUT:
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion and Input.mouse_mode == Input.MOUSE_MODE_CAPTURED:
		rotate_y(-event.relative.x * mouse_sensitivity)
		$Camera3D.rotate_x(-event.relative.y * mouse_sensitivity)
		$Camera3D.rotation.x = clampf($Camera3D.rotation.x, -deg_to_rad(70), deg_to_rad(70))
	if event.is_action_pressed("ui_cancel"):
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	if event.is_action_pressed("click"):
		if Input.mouse_mode == Input.MOUSE_MODE_VISIBLE:
			Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func on_collect_item(type: StringName):
	match type:
		&"speed":
			print("recieved speed")
			var old_speed = max_speed
			max_speed = MAX_SPEED * 2
			await get_tree().create_timer(2).timeout
			max_speed = old_speed
		&"death":
			get_tree().reload_current_scene.call_deferred()
		&"jump":
			if velocity.y > 0.5 * JUMP_SPEED:
				velocity.y += JUMP_SPEED * 0.7
			else:
				velocity.y = JUMP_SPEED 
			velocity.x *= 2.5
			velocity.z *= 2.5
			
		&"shoot":

			var shoot = func():
				var new = proj.duplicate()
				new.attacking = &"Enemy"
				new.visible = true
				proj.speed = 100

				new.target = $Camera3D.global_position + $Camera3D.global_transform.basis.z * -100
				get_tree().root.add_child(new)
				new.global_position = $Camera3D.global_position
				new.init()

			shoot.call()
			await get_tree().create_timer(0.1).timeout
			shoot.call()
			await get_tree().create_timer(0.1).timeout
			shoot.call()
