extends Button


## Make sure to disable this when leaving main game screen (check with a bool in global.gd)
func _ready() -> void:
	for property in theme.get_property_list():
		#print(property)
		pass


func _on_pressed() -> void:
	SignalBus.emit_signal("fold")
	print("click")
	
	if (Global.extra_fold_success):
		for i in Global.extra_fold_amount:
			SignalBus.emit_signal("fold")
			#print("EXTRA FOLD #" + str(i) + "!")
		
