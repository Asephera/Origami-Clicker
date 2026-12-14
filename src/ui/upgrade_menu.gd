extends MarginContainer

@export var shopkeep_quips : Array[String]
@onready var crane_quip: Label = $MarginContainer3/CraneQuips
@onready var tip_button: Button = $MarginContainer4/TipButton
@onready var audio_stream_player: AudioStreamPlayer = $AudioStreamPlayer
@export var tip_cost : int = 1

func _ready() -> void:
	hide_tip_button()

func update_quip() -> void:
	audio_stream_player.play()
	
	crane_quip.text = shopkeep_quips.pick_random()
	if crane_quip.text == 'spare change?':
		tip_button.visible = true
		pass

func hide_tip_button() -> void:
	tip_button.visible = false

func _on_tip_button_pressed() -> void:
	if (Global.num_of_cranes_made >= tip_cost):
		Global.num_of_cranes_made -= tip_cost
	SignalBus.emit_signal("update_count")
