extends AudioStreamPlayer3D

var music1 = preload("res://assets/Under Attack.ogg")

func await_music():
	await finished
	stream = music1
	play()
	await_music()

func _ready():
	await_music()
