extends Node

var Tile = preload("res://tile.tscn")

var board = []
const board_size = 4

func create_new_tile(value: int, x: int, y: int):
	var tile = Tile.instantiate()
	tile.set_value(value)
	tile.set_position_on_board(Vector2(x, y))
	board[x][y] = tile
	add_child(tile)
	
func init_board():
	var b = []
	for x in board_size:
		b.append([])
		for y in board_size:
			b[x].append(null)
	return b
	
func clone_board():
	var new_board = init_board()
	for x in board_size:
		for y in board_size:
			new_board[x][y] = [] if board[x][y] == null else board[x][y]
	return new_board
	
func is_in_bound(position: Vector2):
	return position.x >= 0 && position.x < board_size && position.y >= 0 && position.y <= board_size
	
func move_tiles(move_direction: Vector2):
	var board_pos 
	var primary_direction
	var secondary_direction
	
	match move_direction:
		Vector2.RIGHT:
			board_pos = Vector2(board_size,0)
			primary_direction = Vector2.LEFT
			secondary_direction = Vector2.DOWN
		Vector2.DOWN:
			board_pos = Vector2(0,board_size)
			primary_direction = Vector2.UP
			secondary_direction = Vector2.RIGHT
		Vector2.LEFT:
			board_pos = Vector2(0,0)
			primary_direction = Vector2.RIGHT
			secondary_direction = Vector2.DOWN
		Vector2.UP:
			board_pos = Vector2(0,0)
			primary_direction = Vector2.DOWN
			secondary_direction = Vector2.RIGHT
	
	var new_board = clone_board()
	var current_pos = board_pos
	var secondary_counter = 1
	
	while is_in_bound(current_pos):
		while is_in_bound(current_pos):
			var tile_arr = new_board[current_pos.x][current_pos.y]
			var tile_pos = current_pos
			if tile_arr.length == 1:
				var tile = tile_arr[0]
				var new_pos = current_pos + move_direction
				while is_in_bound(new_pos):
					var neighbors = new_board[new_pos.x][new_pos.y]
					if neighbors.length == 0 || (neighbors.length == 1 && neighbors[0].value == tile.value):
						neighbors.append(tile)
						new_board[tile_pos.x][tile_pos.y] = []
						tile_pos = new_pos			
					else:
						break
					new_pos += move_direction
							
			current_pos += primary_direction
		current_pos = board_pos + secondary_counter * secondary_direction
		
		 


func _ready() -> void:
	board = init_board()
	create_new_tile(1, 0, 0)
	create_new_tile(1, 0, 1)

func _input(event):
	if event.is_action_pressed("ui_left"):
		move_tiles(Vector2.LEFT)
	elif event.is_action_pressed("ui_right"):
		move_tiles(Vector2.RIGHT)
	elif event.is_action_pressed("ui_up"):
		move_tiles(Vector2.UP)
	elif event.is_action_pressed("ui_down"):
		move_tiles(Vector2.DOWN)
