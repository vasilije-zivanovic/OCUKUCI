extends Button

@export var infection_name = "activate"
@export var game_manager : GameManager

func infected(on):
	if (on != infection_name): return
	visible = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	game_manager.start_infection.connect(infected)

func _on_pressed() -> void:
	game_manager.cure_virus(infection_name)
	$Success.play()
	visible = false
