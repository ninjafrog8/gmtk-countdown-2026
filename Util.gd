extends Object
class_name Util

static func squish(group):
	var tween = group.create_tween()

	group.pivot_offset = group.size / 2.0
	tween.tween_property(group, "scale", Vector2(1.2, 1.1), 0.1).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tween.tween_property(group, "scale", Vector2(1.0, 1.0), 0.1)


static func hide(group, unhide: bool = false):
	var tween = group.create_tween()

	group.pivot_offset = group.size / 2.0
	tween.tween_property(group, "scale", Vector2(1.0, 1.0 if unhide else 0.0), 0.2).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	await tween.finished


static func hide3d(group: Node3D, unhide: bool = false):
	var tween = group.create_tween()

	tween.tween_property(group, "scale", Vector3(1.0, 1.0 if unhide else 0.0, 1.0), 0.2).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	await tween.finished

static func display_num(time):
	return str(ceil(time)).pad_decimals(0)

static func make_timer(node: Node, time_sec: float, oneshot : bool = false):
	var timer := Timer.new()
	timer.one_shot = oneshot
	timer.wait_time = time_sec
	node.add_child(timer)
	
	timer.timeout.connect(func(): timer.queue_free())
	timer.start()
	return timer

static func play_sound(audio: AudioStreamPlayer3D, stream):

	audio.stream = stream
	audio.play()

	audio.pitch_scale = randf_range(0.85, 1.15)
