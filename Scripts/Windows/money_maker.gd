extends WindowHandler

var promise := 0

func start(time,p,mi,ma):
	$Timer.start(time)
	
	$NoRisk.disabled = true
	$MediumRisk.disabled = true
	$HighRisk.disabled = true
	promise = p
	
	game_manager.download_paused = true
		
	var virus_amount = randi_range(mi,ma)
	for i in range(virus_amount):
		game_manager.add_virus()

func _process(_delta: float) -> void:
	$Countdown.text = str(ceil($Timer.time_left)).trim_suffix(".0") if $Timer.time_left > 0 else ""
	
	if can_drag and Input.is_action_pressed("drag"):
		global_position += mouse_delta
		mouse_delta = Vector2.ZERO
	elif can_drag and stopping:
		can_drag = false
		stopping = false
	elif stopping:
		stopping = false

func _on_no_risk_pressed() -> void:
	start(15,10,0,0)

func _on_medium_risk_pressed() -> void:
	start(30,25,0,2)

func _on_high_risk_pressed() -> void:
	start(60,60,1,4)

func _on_timer_timeout() -> void:
	game_manager.download_paused = false
	game_manager.money+=promise
	$Success.play()
	
	$Cooldown.start()

func _on_cooldown_timeout() -> void:
	$NoRisk.disabled = false
	$MediumRisk.disabled = false
	$HighRisk.disabled = false
