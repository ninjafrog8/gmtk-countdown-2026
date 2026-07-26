extends Control
class_name HUD

@onready var timer: Timer = $Timer

@onready var group: Control = $HBoxContainer
@onready var label: Control = $HBoxContainer/Label

@onready var texture: TextureRect = $HBoxContainer/TextureRect

@onready var inventory: TextureRect = $Inventory

func _ready():
	group.scale.y = 0
	Game.start_countdown.connect(func(img, time, ___):
		Util.hide(group, true)
		texture.texture = img
		timer.start(time)
	)
	Game.full_tick.connect(squish)
	Game.set_item_inventory.connect(func(type):
		if type == null:
			if inventory.texture != null:
				await Util.hide(inventory)
				inventory.texture = null
		else:
			if inventory.texture == null:
				Util.hide(inventory, true)
			else:
				Util.squish(inventory)

			inventory.texture = Game.images.get(type)
			
	)
	Game.interactable.connect(func(value):
		$CenterContainer/InteractWithE.visible = value
	)

func _process(delta):

	label.text = "in " + Util.display_num(timer.time_left)

func squish():
	if timer.time_left <= 0.1:
		Util.hide(group)
	else:
		Util.squish(group)
	# group.pivot_offset = group.size / 2.0
	#
	# var tween = create_tween()
	# tween.tween_property(group, "scale", Vector2(1.2, 1.1), 0.1).set_trans(Tween.TRANS_BACK).set_ease(Tween.EASE_OUT)
	# tween.tween_property(group, "scale", Vector2(1.0, 1.0), 0.1)
