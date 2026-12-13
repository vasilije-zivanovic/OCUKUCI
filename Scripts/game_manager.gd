extends Control
class_name GameManager

@export var tab_handler : TabHandler

@export var download_timer: Timer
@export var passive_usage_timer : Timer

var progress = 0
@export var integrity = 100

@export var status = {"cpu": 0, "ram": 0, "disk": 0, "temp": 0}
var last_passive = {"cpu": 0, "ram": 0, "disk": 0, "temp": 0}

var viruses = []
var infected = []

@export_category("Virus")
@export var virus_minimum_usage = 7
@export var virus_maximum_usage = 20
@export var virus_maximum_delay = 120
@export var virus_scene = "res://Scenes/virus.tscn"

@export_category("Download")
@export var download_usage = 40
@export var progress_gain = 5

var game_ended = false
@export var end_screen = "res://Scenes/end_screen.tscn"

signal download_progress(progress)
signal status_updated(status,integrity)
signal start_infection(on)

func end_game():
	var init = load(end_screen).instantiate()
	add_child(init)
	game_ended = true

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
	for virus in viruses:
		if (!is_instance_valid(virus)): return
		if virus.infecting == from:
			infected.erase(virus.infecting)
			virus.queue_free()

# Called when the node enters the scene tree for the first time.dd
func _ready() -> void:
	download_timer.start()
	passive_usage_timer.start()
	$VirusTimer.start()

func _process(_delta: float) -> void:
	status_updated.emit(status,integrity)
	download_usage = 20*progress_gain

func _on_download_timer_timeout() -> void:
	progress+=progress_gain
	download_progress.emit(progress)
	
func _on_passive_usage_timer_timeout() -> void:
	var cpu = randi_range(5,25) + download_usage
	var ram = randi_range(5,25) + download_usage
	var disk = randi_range(5,25)
	var temp = randi_range(5,25)
	last_passive = {"cpu": cpu, "ram": ram, "disk": disk, "temp":temp}
	
	status = last_passive
	for virus in viruses:
		if (!is_instance_valid(virus)): return
		status[virus.resource] += virus.usage * virus.severity
	if status.cpu > 90 or status.ram > 90 or status.disk > 90 or status.temp > 90:
		integrity-=10
		
	if integrity <= 0 and !game_ended:
		end_game()

func _on_virus_timer_timeout() -> void:
	$VirusTimer.start(randi_range(5,virus_maximum_delay))
	add_virus()
