extends Node


func _ready():
	match Game.current_level:
		0:
			Game.countdown.call_deferred(&"death", 20)
		1:
			Game.countdown.call_deferred(&"jump", 5)
		2:
			Game.countdown.call_deferred(&"shoot", 10)

	
