extends Node

var rng : RandomNumberGenerator = RandomNumberGenerator.new()

var num_of_clicks : int = 0
var num_of_cranes_made : int = 0

var every_crane : Array[Node2D]

# Upgrades
var num_of_active_cranes : int = 0
var extra_fold_amount : int = 0
var extra_fold_chance : float = 0.3
var is_space_bar_unlocked : bool = false
var is_right_click_unlocked : bool = false


func _ready() -> void:
	num_of_clicks = 0
	num_of_cranes_made = 0
	
	every_crane = []
	
	num_of_active_cranes = 0
	extra_fold_amount = 0
	extra_fold_chance = 0.3
	is_space_bar_unlocked = false
	is_right_click_unlocked = false

func extra_fold_success() -> bool:
	if (rng.randf_range(0.0, 1.0) <= extra_fold_chance):
		return true
	return false
