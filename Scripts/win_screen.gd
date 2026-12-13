extends "res://Scripts/game_over.gd"

@export var game_manager : GameManager

func _ready() -> void:
	$Panel/Viruses.text = str(game_manager.viruses.size())
	
	var tween = get_tree().create_tween()
	tween.tween_property(self,"modulate",Color(1,1,1,1),1)
