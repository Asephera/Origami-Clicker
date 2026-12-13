extends Node2D

@onready var origami_sprite: Sprite2D = $Sprite2D

var frame = 0
var total_frames = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	SignalBus.fold.connect(fold_paper)
	total_frames = origami_sprite.hframes

func fold_paper() -> void:
	Global.num_of_clicks += 1
	frame += 1
	
	if frame >= total_frames:
		Global.num_of_cranes += 1
		frame = 0
	
	origami_sprite.frame = frame
	SignalBus.emit_signal("folded")
