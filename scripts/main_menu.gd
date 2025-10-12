extends Panel

signal start_game
signal restart_game

var MenuItem = preload("uid://b0rmkomt6h1hf")

@onready var itemsParent = $Container/VBoxContainer

var play_button
var continue_button
var setting_button
var restart_button


# start menu
# PLAY
# SETTING

# in game menu
# CONTINUE
# RESTART
# SETTING

# game over
# RESTART
# SETTING

func _ready() -> void:
	play_button = MenuItem.instantiate()
	play_button.text = "HRÁT"
	play_button.connect("pressed", _on_play_button_pressed)
	
	continue_button = MenuItem.instantiate()
	continue_button.text = "POKRAČOVAT"
	continue_button.connect("pressed", _on_play_button_pressed)
	
	setting_button = MenuItem.instantiate()
	setting_button.text = "NASTAVENÍ"
	
	restart_button = MenuItem.instantiate()
	restart_button.text = "ZAČÍT ZNOVU"
	restart_button.connect("pressed", _on_restart_button_pressed)
	
	itemsParent.add_child(play_button)
	itemsParent.add_child(setting_button)
	
func _on_play_button_pressed() -> void:
	start_game.emit()
	
func _on_restart_button_pressed() -> void:
	restart_game.emit()
	
func open_in_game_menu():
	clear_menu()
	itemsParent.add_child(continue_button)
	itemsParent.add_child(restart_button)
	itemsParent.add_child(setting_button)

func clear_menu():
	for n in itemsParent.get_children():
		itemsParent.remove_child(n)
