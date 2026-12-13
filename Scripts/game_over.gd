extends ColorRect

func _ready() -> void:
	var tween = get_tree().create_tween()
	tween.tween_property(self,"modulate",Color(1,1,1,1),1)

func _on_restart_pressed() -> void:
	get_tree().reload_current_scene()

func _on_exit_pressed() -> void:
	get_tree().quit()
