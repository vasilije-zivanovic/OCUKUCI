extends WindowHandler

@export var progress_bar : ProgressBar

func update_progress(p):
	progress_bar.value = p
	$Bandwith.visible = game_manager.download_paused
	$CheckButton.disabled = game_manager.download_paused

func _ready() -> void:
	game_manager.download_progress.connect(update_progress)

func _on_check_button_toggled(toggled_on: bool) -> void:
	game_manager.progress_gain = game_manager.default_gain+2 if toggled_on == true else game_manager.default_gain
