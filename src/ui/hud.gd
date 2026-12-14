extends Control

@onready var crane_counter: Label = $MarginContainer2/CraneCounter
@onready var click_counter: Label = $MarginContainer2/ClickCounter
@onready var upgrade_menu: MarginContainer = $UpgradeMenu
@onready var upgrade_crane_amount_button: Button = $UpgradeMenu/MarginContainer/VBoxContainer/UpgradeCraneAmount

var upgrade_crane_amount_cost : int = 5

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update_counters()
	SignalBus.folded.connect(update_counters)
	upgrade_crane_amount_button.text = "+1 crane  (" + str(upgrade_crane_amount_cost) + ")"
	upgrade_menu.visible = false

func update_counters() -> void:
	crane_counter.text = str(Global.num_of_cranes_made) + " cranes"
	click_counter.text = str(Global.num_of_clicks) + " folds"

func _on_upgrades_button_pressed() -> void:
	upgrade_menu.visible = true
	upgrade_menu.update_quip()

func _on_back_button_pressed() -> void:
	upgrade_menu.visible = false
	upgrade_menu.hide_tip_button()


func _on_upgrade_crane_amount_pressed() -> void:
	if (Global.num_of_cranes_made >= upgrade_crane_amount_cost):
		Global.num_of_cranes_made -= upgrade_crane_amount_cost
		SignalBus.add_crane.emit()
		upgrade_crane_amount_cost += Global.num_of_active_cranes * 2
		upgrade_crane_amount_button.text = "+1 crane  (" + str(upgrade_crane_amount_cost) + ")"
