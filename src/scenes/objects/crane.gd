extends Node2D

@onready var sprite_2d: Sprite2D = $RigidBody2D/Sprite2D
@onready var rigid_body_2d: RigidBody2D = $RigidBody2D

@export var force_multiplier: float = 300.0


var frame = 0
var total_frames = 0

func _ready() -> void:
	SignalBus.fold.connect(fold_paper)
	total_frames = sprite_2d.hframes

func fold_paper() -> void:
	frame += 1
	if frame >= total_frames:
		Global.num_of_cranes_made += 1
		frame = 0
	sprite_2d.frame = frame
	
	rigid_body_2d.apply_force( Vector2(randf_range(-force_multiplier, force_multiplier), randf_range(-force_multiplier, force_multiplier)) )
	rigid_body_2d.apply_torque_impulse( randf_range(-force_multiplier, force_multiplier) )
	## NOTE: potential influence the force by mouse position? influence force moreso away from mouse so the mouse is a fun instrument to play with?
