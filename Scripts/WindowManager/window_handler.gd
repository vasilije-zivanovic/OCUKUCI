extends Panel
class_name WindowHandler

var can_drag := false
var stopping := false
var mouse_delta := Vector2.ZERO

@export var tab_handler : TabHandler
@export var game_manager : GameManager

func _input(event):
	if event is InputEventMouseMotion:
		mouse_delta = event.relative

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Title.text = name
	
func _process(_delta: float) -> void:
	if can_drag and Input.is_action_pressed("drag"):
		global_position += mouse_delta
		mouse_delta = Vector2.ZERO
	elif can_drag and stopping:
		can_drag = false
		stopping = false
	elif stopping:
		stopping = false

func close():
	tab_handler.delete_tab(self)

func _on_mouse_entered() -> void:
	can_drag = true

func _on_mouse_exited() -> void:
	stopping = true

func _on_close_pressed() -> void:
	close()
