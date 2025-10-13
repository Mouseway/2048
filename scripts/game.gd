extends Node2D

enum {START, PLAY, OPEN_MENU, GAME_OVER}

@onready var menu = $MainMenu
@onready var board = $Board

var game_state = START 

func _ready() -> void:
	board.set_process_input(false)
		
func open_menu():
	board.set_process_input(false)
	menu.visible = true
	match game_state:
		OPEN_MENU: menu.open_in_game_menu()
		GAME_OVER: menu.open_game_over_menu()
		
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
				game_state = OPEN_MENU
				open_menu()
			OPEN_MENU: close_menu()


func _on_board_game_over() -> void:
	game_state = GAME_OVER
	open_menu()
