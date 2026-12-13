extends "res://Scripts/game_over.gd"

@export var game_manager : GameManager

func _ready() -> void:
	$Panel/Viruses.text = str(game_manager.viruses.size())
	$Panel/Time.text = "time: "+game_manager.format_time(game_manager.game_time)
	$Yipee.play()
	
	var tween = get_tree().create_tween()
	tween.tween_property(self,"modulate",Color(1,1,1,1),1)
