extends Control

@onready var crane_counter: Label = $MarginContainer2/CraneCounter
@onready var click_counter: Label = $MarginContainer2/ClickCounter
@onready var upgrade_menu: MarginContainer = $UpgradeMenu

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update_counters()
	SignalBus.folded.connect(update_counters)
	upgrade_menu.visible = false

func update_counters() -> void:
	crane_counter.text = str(Global.num_of_cranes_made) + " cranes"
	click_counter.text = str(Global.num_of_clicks) + " clicks"

func _on_upgrades_button_pressed() -> void:
	upgrade_menu.visible = true

func _on_back_button_pressed() -> void:
	upgrade_menu.visible = false
