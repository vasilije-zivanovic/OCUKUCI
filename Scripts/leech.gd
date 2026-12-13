extends TextureButton

@export var game_manager : GameManager

@export var max_x = 400
@export var max_y = 300
@export var min_x = 110
@export var min_y = 8

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	game_manager.leeches+=1
	global_position = Vector2(randi_range(min_x,max_x),randi_range(min_y,max_y))

func _pressed() -> void:
	if game_manager.add_trash():
		game_manager.get_node("Trash").play()
		queue_free()
	else:
		$Error.play()
