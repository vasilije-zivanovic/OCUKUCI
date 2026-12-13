extends TextureButton
class_name AppButton

@export var tab_handler : TabHandler

@export var app_name = "test 3"
@export var window_path := "res://Scenes/Windows/testwindow.tscn"

func _ready() -> void:
	$Label.text = app_name

func _on_pressed() -> void:
	var scene = load(window_path)
	tab_handler.new_tab(app_name,texture_normal,scene)
