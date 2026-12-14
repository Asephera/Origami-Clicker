extends Control

@onready var crane_counter: Label = $MarginContainer2/CraneCounter
@onready var click_counter: Label = $MarginContainer2/ClickCounter

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update_counters()
	SignalBus.folded.connect(update_counters)

func update_counters() -> void:
	crane_counter.text = str(Global.num_of_cranes_made) + " cranes"
	click_counter.text = str(Global.num_of_clicks) + " clicks"
