extends Node2D

enum {START, PLAY, OPEN_MENU}

@onready var menu = $MainMenu
@onready var board = $Board

var game_state = START 

func _ready() -> void:
	board.set_process_input(false)
		
func open_menu():
	game_state = OPEN_MENU
	board.set_process_input(false)
	menu.visible = true
	
func close_menu():
	game_state = PLAY
	board.set_process_input(true)
	menu.visible = false
	
func _on_main_menu_start_game() -> void:
	if game_state == START or game_state == OPEN_MENU:
		close_menu()
		
func _on_main_menu_restart_game() -> void:
	board.start_new_game()
	close_menu()

		
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel"):
		match game_state:
			PLAY: 
				open_menu()
				menu.open_in_game_menu()
			OPEN_MENU: close_menu()
