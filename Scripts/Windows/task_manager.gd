extends WindowHandler

@export var cpu_bar : ProgressBar
@export var ram_bar : ProgressBar
@export var disk_bar : ProgressBar
@export var temp_bar : ProgressBar
@export var integrity_bar : ProgressBar

func status_updated(status,integrity):
	cpu_bar.value = status.cpu
	ram_bar.value = status.ram
	disk_bar.value = status.disk
	temp_bar.value = status.temp
	integrity_bar.value = integrity

func _ready() -> void:
	game_manager.status_updated.connect(status_updated)
