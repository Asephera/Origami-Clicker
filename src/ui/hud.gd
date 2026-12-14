extends Control

@onready var crane_counter: Label = $MarginContainer2/CraneCounter
@onready var click_counter: Label = $MarginContainer2/ClickCounter
@onready var upgrade_menu: MarginContainer = $UpgradeMenu
@onready var upgrade_crane_amount_button: Button = $UpgradeMenu/MarginContainer/VBoxContainer/UpgradeCraneAmount
@onready var double_fold_button: Button = $UpgradeMenu/MarginContainer/VBoxContainer/DoubleFoldButton

@export var upgrade_crane_amount_cost : int = 5
@export var upgrade_double_fold_amount_cost : int = 50
@export var upgrade_fold_chance_amount : float = 0.05

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update_counters()
	SignalBus.folded.connect(update_counters)
	
	upgrade_crane_amount_button.text = "+1 crane  (" + str(upgrade_crane_amount_cost) + ")"
	double_fold_button.text = "+1 extra fold  (" + str(upgrade_double_fold_amount_cost) + ")"
	
	upgrade_menu.visible = false

func update_counters() -> void:
	crane_counter.text = str(Global.num_of_cranes_made) + " cranes"
	click_counter.text = str(Global.num_of_clicks) + " clicks"

func _on_upgrades_button_pressed() -> void:
	upgrade_menu.visible = true

func _on_back_button_pressed() -> void:
	upgrade_menu.visible = false

func _on_upgrade_crane_amount_pressed() -> void:
	if (Global.num_of_cranes_made >= upgrade_crane_amount_cost):
		Global.num_of_cranes_made -= upgrade_crane_amount_cost
		SignalBus.add_crane.emit()
		upgrade_crane_amount_cost += Global.num_of_active_cranes * 2
		
		upgrade_crane_amount_button.text = "+1 crane  (" + str(upgrade_crane_amount_cost) + ")"
		update_counters() 

func _on_double_fold_button_pressed() -> void:
	if (Global.num_of_cranes_made >= upgrade_double_fold_amount_cost):
		Global.num_of_cranes_made -= upgrade_double_fold_amount_cost
		Global.extra_fold_amount += 1
		
		if (Global.extra_fold_chance + upgrade_fold_chance_amount <= 1.0):
			Global.extra_fold_chance += upgrade_fold_chance_amount
		else:
			Global.extra_fold_chance = 1.0
		
		double_fold_button.text = "+1 extra fold  (" + str(upgrade_double_fold_amount_cost) + ")"
		update_counters() 
