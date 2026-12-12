extends WindowHandler

@export var progress_bar : ProgressBar

func update_progress(p):
	progress_bar.value = p

func _ready() -> void:
	game_manager.download_progress.connect(update_progress)

func _on_check_button_toggled(toggled_on: bool) -> void:
	game_manager.progress_gain = 3 if toggled_on == true else 1
