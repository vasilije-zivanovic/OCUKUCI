extends WindowHandler

@export var progress_bar : ProgressBar

func update_progress(p):
	progress_bar.value = p

func _ready() -> void:
	game_manager.download_progress.connect(update_progress)
