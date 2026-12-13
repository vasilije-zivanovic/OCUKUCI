extends WindowHandler

@export var infection_name = "notpad"

func infected(on):
	if (on != infection_name): return
	$TextEdit.visible = false
	$Fail.visible = true
	
func cured(on):
	print(on)
	if (on != infection_name): return
	$TextEdit.visible = true
	$Fail.visible = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Title.text = name
	if game_manager.infected.has(infection_name): infected(infection_name)
	game_manager.start_infection.connect(infected)
	game_manager.cure_infection.connect(cured)
