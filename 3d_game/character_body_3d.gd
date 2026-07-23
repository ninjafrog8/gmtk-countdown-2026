extends CharacterBody3D


const SPEED = 8
const RUN_SPEED = 15
const GRAVITY = 63
const JUMP_SPEED = 20

const mouse_sensitivity = 0.002

@onready var coyote_time: Timer = $CoyoteTime
@onready var jump_buffer: Timer = $JumpBuffer

var actually_jumping = false

func _ready():
	velocity.y = -GRAVITY
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func is_jump_buffer_active():
	return not jump_buffer.is_stopped()

func is_coyote_time_active():
	return not coyote_time.is_stopped()

func _physics_process(delta: float) -> void:
	var speed = SPEED
	if Input.is_action_pressed("run"): 
		speed = RUN_SPEED

	if is_on_floor() or is_on_wall():
		actually_jumping = false


	if Input.is_action_just_pressed("jump"):
		jump_buffer.start(0.1)

	if is_on_floor():
		velocity.y = 0
		coyote_time.start(0.1)

	else: 
		if velocity.y > 0 and Input.is_action_just_released("jump") and actually_jumping == true:
			actually_jumping = false
			velocity.y *= 0.5
		# velocity = Vector3(0, lerp(velocity.y, -GRAVITY, 0.05), 0)
		velocity.y -= GRAVITY * delta

	if is_coyote_time_active() and is_jump_buffer_active():
		coyote_time.stop()
		jump_buffer.stop()
		velocity.y = JUMP_SPEED
		actually_jumping = true

	var input = Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var movement_dir = transform.basis * Vector3(input.x, 0, input.y)
	velocity.x = movement_dir.x * speed
	velocity.z = movement_dir.z * speed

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
