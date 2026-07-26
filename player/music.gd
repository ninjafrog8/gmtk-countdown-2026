extends AudioStreamPlayer3D

var music1 = preload("res://assets/Under Attack.ogg")

func _ready():
	await finished
	stream = music1
	play()
