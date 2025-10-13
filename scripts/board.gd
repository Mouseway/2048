extends Node

signal game_over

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
	
func foreach_pos(callback: Callable):
	for x in board_size:
		for y in board_size:
			callback.call(x, y)
	
func clone_board():
	var new_board = init_board()
	foreach_pos(func (x, y): 
		new_board[x][y] = [] if board[x][y] == null else [board[x][y]]
	)
	return new_board
	
func is_in_bound(position: Vector2):
	return position.x >= 0 && position.x < board_size && position.y >= 0 && position.y < board_size
	
func is_game_over() -> bool:
	for x in board_size:
		for y in board_size:
			if x > 0 and board[x - 1][y].value == board[x][y].value:
				return false
			if y > 0 and board[x][y-1].value == board[x][y].value:
				return false
	return true
	
func create_random_tile():
	var free_vectors = []
	foreach_pos(func (x, y):
		if board[x][y] == null:
			free_vectors.append(Vector2(x, y))
	)
	var pos = free_vectors.pick_random()
	if pos != null:
		create_new_tile(1, pos.x, pos.y)
	if free_vectors.size() == 1 and is_game_over():
		game_over.emit()
	
func move_tiles(move_direction: Vector2):
	var board_pos 
	var primary_direction
	var secondary_direction
	
	match move_direction:
		Vector2.RIGHT:
			board_pos = Vector2(board_size - 1,0)
			primary_direction = Vector2.LEFT
			secondary_direction = Vector2.DOWN
		Vector2.DOWN:
			board_pos = Vector2(0,board_size - 1)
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
	var anything_moved = false
	
	set_process_input(false)
	while is_in_bound(current_pos):
		while is_in_bound(current_pos):
			var tile_arr = new_board[current_pos.x][current_pos.y]
			var tile_pos = current_pos
			if tile_arr.size() == 1:
				var tile = tile_arr[0]
				var new_pos = current_pos + move_direction
				while is_in_bound(new_pos):
					var neighbors = new_board[new_pos.x][new_pos.y]
					if neighbors.size() == 0 || (neighbors.size() == 1 && neighbors[0].value == tile.value):
						neighbors.append(tile)
						new_board[tile_pos.x][tile_pos.y] = []
						tile_pos = new_pos
						anything_moved = true
					else:
						break
					new_pos += move_direction
							
			current_pos += primary_direction
		current_pos = board_pos + secondary_counter * secondary_direction
		secondary_counter += 1
	
	var tweens: Array[Tween] = []
	for x in board_size:
		for y in board_size:
			var tiles_arr = new_board[x][y]
			if tiles_arr.size() == 0:
				board[x][y] = null
				continue
			
			var tile = tiles_arr[0]
			board[x][y] = tile
			tile.slide_to(Vector2(x, y))
			
			if tiles_arr.size() == 2:
				var tween = tiles_arr[1].slide_to(Vector2(x, y),
					func ():
						tiles_arr[1].queue_free()
						tile.set_value(board[x][y].value*2)
				)
				tweens.append(tween)
				
	for tween in tweens:
		await tween.finished
		
	if anything_moved:
		create_random_tile()

	set_process_input(true)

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

func start_new_game():
	foreach_pos(func (x, y):
		var tile = board[x][y]
		if tile != null:
			tile.queue_free()
			board[x][y] = null
	)
	create_new_tile(1, 0, 0)
	create_new_tile(1, 0, 1)
