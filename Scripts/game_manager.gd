extends Control
class_name GameManager

@export var download_timer: Timer
@export var passive_usage_timer : Timer

var progress = 0
@export var progress_gain = 5
@export var status = {"cpu": 0, "ram": 0, "disk": 0, "temp": 0}

signal download_progress(progress)
signal status_updated(status)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	download_timer.start()
	passive_usage_timer.start()

func _process(_delta: float) -> void:
	status_updated.emit(status)

func _on_download_timer_timeout() -> void:
	progress+=progress_gain
	download_progress.emit(progress)

func _on_app_pressed() -> void:
	pass # Replace with function body.
