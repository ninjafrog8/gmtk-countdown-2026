extends StaticBody3D


func _on_area_3d_body_entered(body: Node3D) -> void:
	if body is Player:
		Game.play_success()
		Game.change_level.emit()
