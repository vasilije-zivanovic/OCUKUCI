extends Control
	
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if not get_tree().get_meta("menued_before",false):
		$AnimatedSprite2D.play()
		get_tree().set_meta("menued_before",true)
		await($AnimatedSprite2D.animation_finished)
	$AnimatedSprite2D.visible = false
	$Lobby.play()

func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/computah.tscn")
	
func _on_button_2_pressed() -> void:
	get_tree().quit()

func _on_button_3_pressed() -> void:
	$Panel2.visible = not $Panel2.visible
	
func _on_spin_box_value_changed(value: float) -> void:
	var v = round((value * 100)/60)
	$Panel/Label2.text = str(v).replace(".0","")+" min"
	get_tree().set_meta("progress_tick",value)
