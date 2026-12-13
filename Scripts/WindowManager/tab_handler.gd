extends TabBar
class_name TabHandler

@onready var scene = preload("uid://dueys7n1vqagb")
@export var dir : Control
@export var game_manager : GameManager

var windows = []

func window_exists(n: String):
	var i = 0
	for window in windows:
		if window.name == n:
			return i
		i+=1
	return -1

func new_tab(n: String, icon: Texture2D, sc):
	var exists = window_exists(n)
	if (exists != -1): 
		current_tab = exists 
		return;
	
	var window : WindowHandler = sc.instantiate()
	window.name = n
	
	window.tab_handler = self 
	window.game_manager = game_manager
	window.visible = false
	window.z_index = 1
	
	windows.append(window)
	dir.add_child.call_deferred(window)
	add_tab(n,icon)
	
	current_tab = windows.size()-1
	return window

func close_all():
	for window in windows:
		window.visible = false

func delete_tab(tab):
	var pid = windows.find(tab)
	if current_tab == pid:
		close_all()
	
	if tab.name == "RentaPC": game_manager.download_paused = false
	remove_tab(pid)
	windows.remove_at(pid)
	tab.queue_free()

func _on_tab_changed(tab: int) -> void:
	close_all()
	if tab != -1:
		windows[tab].visible = true

func _on_tab_close_pressed(tab: int) -> void:
	if (tab > windows.size()-1):
		return
	var t : WindowHandler = windows[tab]
	t.close()
