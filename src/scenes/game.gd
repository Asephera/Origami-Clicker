extends Node2D

func _ready() -> void:
	SignalBus.fold.connect(click)

func click() -> void:
	Global.num_of_clicks += 1
	SignalBus.emit_signal("folded") ## WARNING might be out of sync with crane updates and display information incorrectly in the future (for now it works lol)
