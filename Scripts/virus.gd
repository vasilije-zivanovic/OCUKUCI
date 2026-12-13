extends Node2D
class_name Virus

@export var resource := "cpu"
@export var usage := 15
@export var max_minor_time := 7
@export var max_leech := 3
@export var infecting = ""
var severity := 1.0

@export var popup = "res://Scenes/Windows/popup.tscn"
@export var leech = "res://Scenes/leech.tscn"

@export var game_manager : GameManager
@export var tab_handler : TabHandler
@export var effects = ["notpad","browser","activate"]

func popup_accepted():
	severity+=0.2

func make_popup():
	var scene = load(popup)
	var tab = tab_handler.new_tab("Urgent Message!", null, scene)
	if tab:
		tab.popup_accepted.connect(popup_accepted)

func make_leeches():
	if (game_manager.leeches > 6): return
	
	var k = load(leech)
	for i in range(randi_range(1,max_leech)):
		var instance = k.instantiate()
		instance.game_manager = game_manager
		game_manager.add_child(instance)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$EffectTimer.start()
	$MinorTimer.start()

func _on_effect_timer_timeout() -> void:
	infecting = effects[randi_range(0,effects.size()-1)]
	game_manager.start_virus(self)
	$SeverityIncreaseTimer.start()
	

func _on_minor_timer_timeout() -> void:
	$MinorTimer.start(randi_range(5,max_minor_time))
	
	var chosen = randi_range(1,4)
	match chosen:
		1: make_popup()
		2: make_leeches()

func _on_severity_increase_timer_timeout() -> void:
	severity+=0.1
