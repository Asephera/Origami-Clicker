extends Node2D

@onready var sprite_2d: Sprite2D = $RigidBody2D/Sprite2D
@onready var rigid_body_2d: RigidBody2D = $RigidBody2D
@onready var video_stream_player: VideoStreamPlayer = $RigidBody2D/VideoStreamPlayer

@export var force_multiplier: float = 3.0
@export var crazy_mode : bool = false

var frame = 0
var total_frames = 0
var final_force = 1
var base_force = 100

func _ready() -> void:
	SignalBus.fold.connect(fold_paper)
	total_frames = sprite_2d.hframes
	Global.num_of_active_cranes += 1
	Global.every_crane.append(self)
	
	if (randi_range(0, 1) == 1):
		sprite_2d.flip_h = true
	
	#sprite_2d.self_modulate.lightened(0.8)
	sprite_2d.self_modulate.r = randf_range(0.5,0.9)
	sprite_2d.self_modulate.g = randf_range(0.5,0.9)
	sprite_2d.self_modulate.b = randf_range(0.5,0.9)
	sprite_2d.self_modulate.lightened(1)

func fold_paper() -> void:
	frame += 1
	if frame >= total_frames:
		Global.num_of_cranes_made += 1
		frame = 0
	sprite_2d.frame = frame
	
	final_force = base_force * force_multiplier * Global.num_of_active_cranes / 3
	if crazy_mode: final_force *= 50.0
	
	rigid_body_2d.apply_force( Vector2(randf_range(-final_force, final_force), randf_range(-final_force, final_force)) )
	rigid_body_2d.apply_torque_impulse( randf_range(-final_force, final_force) )
	## NOTE: potential influence the force by mouse position? influence force moreso away from mouse so the mouse is a fun instrument to play with?
	## TODO: dont apply force and torque until first few upgrades
	## TODO: when creating crane, pick random hue and somewhat random spawn place

func die() -> void:
	video_stream_player.play()
	await get_tree().create_timer(0.5).timeout
	sprite_2d.visible = false
	await video_stream_player.finished
	#Global.every_crane.erase(self)
	queue_free()
