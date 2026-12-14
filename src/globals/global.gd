extends Node

var rng : RandomNumberGenerator = RandomNumberGenerator.new()

var num_of_clicks : int = 0
var num_of_cranes_made : int = 0

# Upgrades
var num_of_active_cranes : int = 0
var extra_fold_amount : int = 0
var extra_fold_chance : float = 0.3

func extra_fold_success() -> bool:
	if (rng.randf_range(0.0, 1.0) <= extra_fold_chance):
		return true
	return false
