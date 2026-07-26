extends Node3D
class_name Enemy

var player = null

@onready var anim : AnimationPlayer = $"UAL2_Standard/AnimationPlayer"
@onready var skel : Node3D = $UAL2_Standard
@onready var timer: Timer = $Timer

@onready var timer2: Timer = $Timer.duplicate()
@onready var proj: Projectile = $Projectile
@onready var audio: AudioStreamPlayer3D = $Audio

var player_dir: float

func set_player(player_: Player):
	player = player_

func flip():
	pass
	# skel.scale.x = -skel.scale.x

func shoot_projectile():
	var new = proj.duplicate()
	new.visible = true
	new.target = player.global_position
	get_tree().root.add_child(new)
	new.global_position = proj.global_position
	new.init()
	# audio.play()
	Util.play_sound(audio, load("res://assets/audio/laser1.ogg"))

func _ready():
	add_child(timer2)

	Game.player_exists.connect(set_player)
	# proj.visible = true
	await Util.make_timer(self, 1.0 - (0.35 * 3.0/4.0)).timeout
	timer2.start()
	timer2.timeout.connect(flip)
	anim.play(&"OverhandThrow", -1, 4.0 / 3.0)

	await Util.make_timer(self, 0.35 * 3.0/4.0).timeout
	timer.start(1.0)
	timer.timeout.connect(shoot_projectile)

func _process(delta: float) -> void:

	var player_position = player.global_position
	var diff := Vector2(player_position.x - global_position.x, player_position.z - global_position.z)

	player_dir = -diff.angle() + PI/2
	skel.rotation.y = -diff.angle() + PI/2
