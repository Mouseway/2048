extends Panel

@export var value: int = 1
@export var position_on_board:Vector2 

const defaultColor = Color(0.337, 0.337, 0.337, 1.0)
var colors := {
	1: Color(0.192, 0.438, 0.366, 1.0),
	2: Color(0.93, 0.89, 0.85),
	4: Color(0.93, 0.87, 0.78),
	8: Color(0.895, 0.685, 0.76, 1.0),
	16: Color(0.462, 0.415, 0.881, 1.0),
	32: Color(0.255, 0.132, 0.523, 1.0),
}


func set_value(new_value: int):
	value = new_value
	$Label.text = str(new_value)
	var stylebox = StyleBoxFlat.new();
	stylebox.bg_color = colors.get(new_value, defaultColor)
	add_theme_stylebox_override("panel", stylebox)
	
func set_position_on_board(new_position: Vector2):
	position_on_board = new_position
	position.x = new_position.x * size.x
	position.y = new_position.y * size.y
