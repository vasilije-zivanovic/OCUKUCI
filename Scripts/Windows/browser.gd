extends WindowHandler

@export var infection_name = "browser"

func infected(on):
	if (on != infection_name): return
	
	$TabContainer.set_tab_hidden(4,false)
	$TabContainer/Bank.visible = true
	$TabContainer/Bank/LineEdit.text = str(game_manager.money + randi_range(-10,10))
	
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if game_manager.infected.has(infection_name): infected(infection_name)
	game_manager.start_infection.connect(infected)

func _on_line_edit_text_submitted(new_text: String) -> void:
	if new_text.is_empty(): return
	
	match new_text:
		"elgoog choom": $TabContainer/ElgoogChoom.visible = true
		"antivirus": $TabContainer/ResultsAntivirus.visible = true
		"choom": $TabContainer/Choom.visible = true
		"teto": $TabContainer/Teto.visible = true
		_: $TabContainer/Results.visible = true
	

func _on_button_pressed() -> void:
	if $TabContainer/Bank/LineEdit.text == str(game_manager.money):
		$TabContainer.set_tab_hidden(4,true)
		game_manager.cure_virus(infection_name)
		$Success.play()
	else:
		$Error.play()
