extends WindowHandler

var scams = ["your computer has virus","your family will die if you do not press ok","you have received 1,000,000ϑϑϑ!!!!@)#!(@)#(!)@","don't close this window","this is fbi we have your computer we know what you did","godot developers in your area","i am linus torvalds i want 9 million dollar to make linux kernel","you've got mail!","hi im nigerian prince i need 1000ϑ to go back to my home country i will double money","free scholarship study harvard free now","click ok for a billion years of good luck"]
signal popup_accepted

@export var max_x = 400
@export var max_y = 300
@export var min_x = 8
@export var min_y = 8

func do_bad():
	popup_accepted.emit()
	close()

func _ready() -> void:
	$Title2.text = scams[randi_range(0,scams.size()-1)]
	$Timer.start()
	$Nontifikacija.play()
	
	global_position = Vector2(randi_range(min_x,max_x),randi_range(min_y,max_y))

func _on_button_pressed() -> void:
	do_bad()
	
func _on_button_2_pressed() -> void:
	do_bad()

func _on_timer_timeout() -> void:
	do_bad()
