extends Control
class_name GameManager

@export var tab_handler : TabHandler

@export var download_timer: Timer
@export var passive_usage_timer : Timer

var progress := 0
@export var integrity := 100

@export var status = {"cpu": 0, "ram": 0, "disk": 0, "temp": 0}
var last_passive = {"cpu": 0, "ram": 0, "disk": 0, "temp": 0}
var max_passive := 25

var default_damage_max := 70
var cpu_damage_diff := 0
var ram_damage_diff := 0

var viruses = []
var infected = []

@export_category("Virus")
@export var virus_minimum_usage := 7
@export var virus_maximum_usage := 20
@export var virus_maximum_delay := 120
@export var virus_scene := "res://Scenes/virus.tscn"

@export_category("Download")
@export var download_usage := 40
@export var progress_gain := 1
@export var default_gain := 1
var download_paused = false

@export_category("Shop")
var money := 0
@export var adblocker_price := 50
@export var scheduler_price := 70
@export var ethernet_price := 70
@export var ddr4_price := 40
@export var cores_price := 40
@export var ddr5_price := 500

@export_category("Trash")
var trash := 0
@export var max_trash := 6
var leeches = 0
@export var leech_amount := 12

var game_ended := false
var game_time := 0.0
@export var end_screen = "res://Scenes/end_screen.tscn"
@export var win_screen = "res://Scenes/win_screen.tscn"

signal download_progress(progress)
signal status_updated(status,integrity)
signal start_infection(on)
signal cure_infection(on)
signal trash_updated(trash)

# GAME STATE

func format_time(time: float) -> String:
	var minutes: int = int(time / 60.0)
	var seconds: int = int(time) % 60
	var milliseconds: int = int(fmod(time, 1.0) * 100)
	return "%02d:%02d.%02d" % [minutes, seconds, milliseconds]

func end_game():
	var init = load(end_screen).instantiate()
	add_child(init)
	game_ended = true
	
func win_game():
	var init = load(win_screen).instantiate()
	init.game_manager = self
	add_child(init)
	game_ended = true

# VIRUS

func add_virus():
	var sc = load(virus_scene)
	var virus : Virus = sc.instantiate()
	virus.game_manager = self
	virus.tab_handler = tab_handler
	
	virus.infecting = status.keys()[randi_range(0,status.size()-1)]
	virus.usage = randi_range(virus_minimum_usage,virus_maximum_usage)
	
	viruses.append(virus)
	add_child(virus)

func start_virus(virus):
	infected.append(virus.infecting)
	start_infection.emit(virus.infecting)

func cure_virus(from):
	infected.erase(from)
	cure_infection.emit(from)
	for virus in viruses:
		if (!is_instance_valid(virus)): return
		if virus.infecting == from:
			virus.queue_free()

# TRASH

func add_trash():
	if trash < max_trash:
		trash+=1
		leeches-=1
		trash_updated.emit(trash)
		return true
	else:
		return false

func clear_trash():
	trash = 0
	trash_updated.emit(trash)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	download_timer.wait_time = get_tree().get_meta("progress_tick",3)
	download_timer.start()
	passive_usage_timer.start()
	$VirusTimer.start()

func _process(delta: float) -> void:
	game_time+=delta
	status_updated.emit(status,integrity)
	download_usage = 20*progress_gain if download_paused == false else 0
	$Taskbar/Money.text = str(money)+"ϑ"
	$Taskbar/Timer.text = format_time(game_time)
	
	if progress >= 100 and !game_ended:
		print("bimbimbambam") # bim bim bam bam
		win_game()
	if integrity <= 0 and !game_ended:
		end_game()
		
	if Input.is_action_pressed("exit"):
		get_tree().change_scene_to_file("res://Scenes/menu.tscn")

func _on_download_timer_timeout() -> void:
	if download_paused == false: 
		progress+=progress_gain
	download_progress.emit(progress)
	
func _on_passive_usage_timer_timeout() -> void:
	var cpu = randi_range(5,max_passive) + download_usage
	var ram = randi_range(5,max_passive) + download_usage
	var disk = randi_range(5,max_passive)
	var temp = randi_range(5,max_passive)
	last_passive = {"cpu": cpu, "ram": ram, "disk": disk, "temp":temp}
	
	status = last_passive
	for virus in viruses:
		if (!is_instance_valid(virus)): return
		status[virus.resource] += virus.usage * virus.severity
	print(leeches*leech_amount)
	status["disk"] += leeches * leech_amount
	print(status["disk"])
	if status.cpu > default_damage_max+cpu_damage_diff or status.ram > default_damage_max+ram_damage_diff or status.disk > default_damage_max or status.temp > default_damage_max:
		integrity-=10

func _on_virus_timer_timeout() -> void:
	$VirusTimer.start(randi_range(5,virus_maximum_delay))
	add_virus()
