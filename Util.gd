extends Object
class_name Util

static func squish(group):
	var tween = group.create_tween()

	group.pivot_offset = group.size / 2.0
	tween.tween_property(group, "scale", Vector2(1.2, 1.1), 0.1).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	tween.tween_property(group, "scale", Vector2(1.0, 1.0), 0.1)
