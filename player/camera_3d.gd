extends Camera3D
class_name ShakyCam

@export var period_default = 0.3
@export var magnitude_default = 0.4

@onready var timer := Timer.new()

var _is_shaking: bool = false
var _shake_timer: float = 0.0

func _ready():
	add_child(timer)
	timer.one_shot = true

func camera_shake(period = period_default, magnitude = magnitude_default):

	var initial_transform = self.transform 
	var elapsed_time = 0.0

	_shake_timer += period
	if _is_shaking:
		return
	_is_shaking = true

	while _shake_timer > 0.0:
		var offset = Vector3(
			randf_range(-magnitude, magnitude),
			randf_range(-magnitude, magnitude),
			0.0
		)

		self.transform.origin = initial_transform.origin + offset
		_shake_timer -= get_process_delta_time()
		if not is_inside_tree():
			return
		await get_tree().process_frame


	_is_shaking = false
	var tween = create_tween()

	tween.tween_property(self, "transform", initial_transform, 0.1).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	
