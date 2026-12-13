extends WindowHandler

@export var wallpapers = {"default": "res://Sprites/wallpapers/grass.jpg","alien gambit": "res://Sprites/wallpapers/alien_gambit.png","metropolitan": "res://Sprites/wallpapers/metropolitan.png","godo":"res://Sprites/wallpapers/godo.png","albuequerque": "res://Sprites/wallpapers/albuequerque.png"}
@onready var wp : Sprite2D = game_manager.get_node("Wallpaper")

func trash_updated(trash):
	$TrashBar.value = trash
	$TrashBar.max_value = game_manager.max_trash

func _ready() -> void:
	$Title.text = name
	game_manager.trash_updated.connect(trash_updated)
	trash_updated(game_manager.trash)
	
	for wallpaper in wallpapers:
		$OptionButton.add_item(wallpaper)
	$OptionButton.selected = wallpapers.values().find(wp.texture.resource_path)

func _on_option_button_item_selected(index: int) -> void:
	var tex : CompressedTexture2D = load(wallpapers.values()[index])
	wp.texture = tex

func _on_trash_empty_pressed() -> void:
	game_manager.clear_trash()
	$Success.play()
	$TrashEmpty.disabled = true
	$TrashTimer.start()

func _on_trash_timer_timeout() -> void:
	$TrashEmpty.disabled = false
