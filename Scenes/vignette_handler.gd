extends ColorRect

@export var game_manager : GameManager

func average_status():
	var status = game_manager.status
	var x = 0
	for i in status:
		x+=status[i]
	return x/status.size()
	
func log_scale(x: float) -> float:
	var a = x/70
	return a
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	var alpha = log_scale(average_status())
	print(alpha)
	set_instance_shader_parameter("Severity",alpha)
