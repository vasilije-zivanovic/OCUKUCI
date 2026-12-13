extends WindowHandler

@export var wallpapers = {"default": "res://Sprites/wallpapers/grass.jpg","alien gambit": "res://Sprites/wallpapers/alien_gambit.png","metropolitan": "res://Sprites/wallpapers/metropolitan.png","godo":"res://Sprites/wallpapers/godo.png","albuequerque": "res://Sprites/wallpapers/albuequerque.png"}
@onready var wp : Sprite2D = game_manager.get_node("Wallpaper")

func _ready() -> void:
	$Title.text = name
	for wallpaper in wallpapers:
		$OptionButton.add_item(wallpaper)
	$OptionButton.selected = wallpapers.values().find(wp.texture.resource_path)

func _on_option_button_item_selected(index: int) -> void:
	var tex : CompressedTexture2D = load(wallpapers.values()[index])
	wp.texture = tex
