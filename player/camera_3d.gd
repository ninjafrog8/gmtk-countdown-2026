extends Camera3D
class_name ShakyCam

@export var period_default = 0.3
@export var magnitude_default = 0.4

func camera_shake(period = period_default, magnitude = magnitude_default):

	var initial_transform = self.transform 
	var elapsed_time = 0.0

	while elapsed_time < period:
		var offset = Vector3(
			randf_range(-magnitude, magnitude),
			randf_range(-magnitude, magnitude),
			0.0
		)

		self.transform.origin = initial_transform.origin + offset
		elapsed_time += get_process_delta_time()
		await get_tree().process_frame

	self.transform = initial_transform
