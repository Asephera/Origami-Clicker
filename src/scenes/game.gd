extends Node2D

@export var debug : bool = false

@onready var background_music: AudioStreamPlayer = $BackgroundMusic

const CRANE = preload("uid://biiajwfxloyii")

func _ready() -> void:
	background_music.play()
	
	SignalBus.fold.connect(click)
	SignalBus.add_crane.connect(add_crane)
	SignalBus.stop_all_music.connect(stop_music)
	
	if debug:
		Global.num_of_cranes_made = 500000

func click() -> void:
	Global.num_of_clicks += 1
	SignalBus.emit_signal("update_count") ## WARNING might be out of sync with crane updates and display information incorrectly in the future (for now it works lol)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("add_crane") and debug:
		add_crane()

func add_crane() -> void:
	add_child(CRANE.instantiate())


func _on_background_music_finished() -> void:
	background_music.play()

func stop_music() -> void:
	background_music.stop()
