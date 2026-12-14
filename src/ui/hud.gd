extends Control

@onready var crane_counter: Label = $GameUI/CraneCounter
@onready var click_counter: Label = $GameUI/ClickCounter
@onready var upgrade_menu: MarginContainer = $UpgradeMenu
@onready var mouse_killer: MarginContainer = $MouseKiller
@onready var game_ui: MarginContainer = $GameUI
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var credits: MarginContainer = $Credits
@onready var credits_music: AudioStreamPlayer = $CreditsMusic
@onready var new_game_button: Button = $Credits/MarginContainer/VBoxContainer/NewGameButton

# UPGRADE BUTTONS
@onready var upgrade_crane_amount_button: Button = $UpgradeMenu/MarginContainer/VBoxContainer/UpgradeCraneAmount
@onready var double_fold_button: Button = $UpgradeMenu/MarginContainer/VBoxContainer/DoubleFoldButton
@onready var space_bar_fold_button: Button = $UpgradeMenu/MarginContainer/VBoxContainer/SpaceBarFoldButton
@onready var right_click_fold_button: Button = $UpgradeMenu/MarginContainer/VBoxContainer/RightClickFoldButton
@onready var explode_everything_button: Button = $UpgradeMenu/MarginContainer/VBoxContainer/ExplodeEverything

# EXTRA CRANE UPGRADE
@export var upgrade_crane_amount_cost : int = 5
var crane_upgrades_purchased : int = 0

# EXTRA FOLD UPGRADE
@export var upgrade_double_fold_amount_cost : int = 50
@export var upgrade_fold_chance_amount : float = 0.05
var fold_upgrades_purchased : int = 0

# SPACE BAR UPGRADE
@export var space_bar_unlock_cost : int = 300 

# RIGHT CLICK UPGRADE
@export var right_click_unlock_cost : int = 2500

# EXPLODE EVERYTHING UPGRADE
@export var explode_everything_cost : int = 100000

# Explode Everything vars
@onready var video_stream_player: VideoStreamPlayer = $VideoStreamPlayer
@export var crane_explosion_ogv : VideoStreamTheora
@export var chromakey_black : ShaderMaterial

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update_counters_and_labels()
	SignalBus.update_count.connect(update_counters)
	upgrade_menu.visible = false
	mouse_killer.mouse_filter = 2
	new_game_button.disabled = true

func update_counters_and_labels() -> void:
	update_counters()
	update_shop_labels()
	update_available_upgrades()

func update_shop_labels() -> void:
	upgrade_crane_amount_button.text = "x" + str(crane_upgrades_purchased + 2) + " cranes  (" + str(upgrade_crane_amount_cost) + ")"
	double_fold_button.text = "x" + str(fold_upgrades_purchased + 1) + " extra folds  (" + str(upgrade_double_fold_amount_cost) + ")"
	if (!Global.is_space_bar_unlocked):
		space_bar_fold_button.text = "space bar to fold (" +  str(space_bar_unlock_cost) + ")"
	if (!Global.is_right_click_unlocked):
		right_click_fold_button.text = "right click to fold (" + str(right_click_unlock_cost) + ")"
	explode_everything_button.text = "BLOW UP EVERYTHING (" + str(explode_everything_cost) + ")"

func update_counters() -> void:
	crane_counter.text = str(Global.num_of_cranes_made) + " cranes"
	click_counter.text = str(Global.num_of_clicks) + " folds"

func hide_shop() -> void:
	upgrade_menu.visible = false
	upgrade_menu.hide_tip_button()

func hide_ui() -> void:
	game_ui.visible = false

func update_available_upgrades() -> void:
	upgrade_crane_amount_button.disabled = false
	double_fold_button.disabled = false
	if (!Global.is_space_bar_unlocked):
		space_bar_fold_button.disabled = false
	if (!Global.is_right_click_unlocked):
		right_click_fold_button.disabled = false
	
	var crane_total = Global.num_of_cranes_made 
	
	if (crane_total < upgrade_crane_amount_cost):
		upgrade_crane_amount_button.disabled = true
	if (crane_total < upgrade_double_fold_amount_cost):
		double_fold_button.disabled = true
	if (crane_total < space_bar_unlock_cost):
		space_bar_fold_button.disabled = true
	if (crane_total < right_click_unlock_cost):
		right_click_fold_button.disabled = true

func _on_upgrades_button_pressed() -> void:
	upgrade_menu.visible = true
	update_available_upgrades()
	upgrade_menu.update_quip()

func _on_back_button_pressed() -> void:
	hide_shop()

func _on_upgrade_crane_amount_pressed() -> void:
	if (Global.num_of_cranes_made >= upgrade_crane_amount_cost):
		Global.num_of_cranes_made -= upgrade_crane_amount_cost
		SignalBus.add_crane.emit()
		upgrade_crane_amount_cost += Global.num_of_active_cranes * 2
		
		crane_upgrades_purchased += 1
		update_counters_and_labels()

func _on_double_fold_button_pressed() -> void:
	if (Global.num_of_cranes_made >= upgrade_double_fold_amount_cost):
		Global.num_of_cranes_made -= upgrade_double_fold_amount_cost
		Global.extra_fold_amount += 1
		
		if (Global.extra_fold_chance + upgrade_fold_chance_amount <= 1.0):
			Global.extra_fold_chance += upgrade_fold_chance_amount
		else:
			Global.extra_fold_chance = 1.0
		
		fold_upgrades_purchased += 1
		upgrade_double_fold_amount_cost += fold_upgrades_purchased * 10
		update_counters_and_labels()

func _on_space_bar_fold_button_pressed() -> void:
	if (Global.num_of_cranes_made >= space_bar_unlock_cost && !Global.is_space_bar_unlocked):
		Global.num_of_cranes_made -= space_bar_unlock_cost
		Global.is_space_bar_unlocked = true
		space_bar_fold_button.text = "space bar to fold (SOLD)"
		space_bar_fold_button.disabled = true
		update_counters_and_labels()

func _on_right_click_fold_button_pressed() -> void:
	if (Global.num_of_cranes_made >= right_click_unlock_cost && !Global.is_right_click_unlocked):
		Global.num_of_cranes_made -= right_click_unlock_cost
		Global.is_right_click_unlocked = true
		right_click_fold_button.text = "right click to fold (SOLD)"
		right_click_fold_button.disabled = true
		update_counters_and_labels()

func _on_explode_everything_pressed() -> void:
	if (Global.num_of_cranes_made >= explode_everything_cost):
		mouse_killer.mouse_filter = 0
		SignalBus.stop_all_music.emit()
		video_stream_player.play()
		await get_tree().create_timer(0.25).timeout
		hide_shop()
		hide_ui()
		
		await video_stream_player.finished
		for crane in Global.every_crane:
			crane.die()
			await get_tree().create_timer(0.2).timeout
		
		show_credits()

func show_credits() -> void:
	animation_player.play("fade_in_background")
	credits.visible = true
	credits_music.play()
	await animation_player.animation_finished
	new_game_button.disabled = false

func _on_new_game_button_pressed() -> void:
	Global._ready()
	get_tree().reload_current_scene()
