extends Panel

signal start_game
signal restart_game

var MenuItem = preload("uid://b0rmkomt6h1hf")

@onready var itemsParent = $Container/VBoxContainer

var play_button
var continue_button
var setting_button
var restart_button
var game_over_label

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
	
	game_over_label = Label.new()
	game_over_label.text = "KONEC HRY"
	game_over_label.add_theme_font_size_override("font_size", 30)
	game_over_label.add_theme_color_override("font_color", Color.RED)
	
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
	
func open_game_over_menu():
	clear_menu()
	itemsParent.add_child(game_over_label)
	itemsParent.add_child(restart_button)
	itemsParent.add_child(setting_button)

func clear_menu():
	for n in itemsParent.get_children():
		itemsParent.remove_child(n)
