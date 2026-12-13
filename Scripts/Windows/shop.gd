extends WindowHandler

# worst code ever

func _ready() -> void:
	$Title.text = name
	
	$GridContainer/Adblocker.text = str(game_manager.adblocker_price)+"ϑ"
	$GridContainer/Ethernet.text = str(game_manager.ethernet_price)+"ϑ"
	$GridContainer/Ddr4.text = str(game_manager.ddr4_price)+"ϑ"
	$GridContainer/More_cores.text = str(game_manager.cores_price)+"ϑ"
	
	$GridContainer/Scheduler.disabled = false if game_manager.scheduler_price > 0 else true
	$GridContainer/Ddr5.disabled = false if game_manager.ddr5_price > 0 else true

func charge(price):
	if (game_manager.money >= price):
		game_manager.money -= price
		return true
	else:
		return false

func _on_adblocker_pressed() -> void:
	if (charge(game_manager.adblocker_price)):
		game_manager.adblocker_price*=2
		$GridContainer/Adblocker.text = str(game_manager.adblocker_price)+"ϑ"
		
		for virus in game_manager.viruses:
			if (!is_instance_valid(virus)): return
			virus.max_minor_time += 5

func _on_scheduler_pressed() -> void:
	if (charge(game_manager.scheduler_price)):
		game_manager.scheduler_price = 0
		game_manager.max_passive -= 10
		$GridContainer/Scheduler.disabled = true

func _on_ethernet_pressed() -> void:
	if (charge(game_manager.ethernet_price)):
		game_manager.download_usage -= 10
		game_manager.ethernet_price*=2
		$GridContainer/Ethernet.text = str(game_manager.ethernet_price)+"ϑ"
		
func _on_ddr_4_pressed() -> void:
	if (charge(game_manager.ddr4_price)):
		game_manager.ram_damage_diff += 10
		game_manager.ddr4_price*=2
		$GridContainer/Ddr4.text = str(game_manager.ddr4_price)+"ϑ"

func _on_more_cores_pressed() -> void:
	if (charge(game_manager.cores_price)):
		game_manager.cpu_damage_diff += 10
		game_manager.cores_price*=2
		$GridContainer/More_cores.text = str(game_manager.cores_price)+"ϑ"
		
func _on_ddr_5_pressed() -> void:
	if (charge(game_manager.ddr5_price)):
		game_manager.ram_damage_diff += 30
		game_manager.ddr5_price = 0
		$GridContainer/Ddr5.disabled = true
