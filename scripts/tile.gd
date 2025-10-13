extends Panel

@export var value: int = 1
@export var position_on_board:Vector2 

const defaultColor = Color(0.337, 0.337, 0.337, 1.0)
var colors := {
	1: Color(0.85, 0.93, 0.98, 1.0),
	2: Color(0.80, 0.93, 0.86, 1.0),
	4: Color(0.97, 0.92, 0.75, 1.0),
	8: Color(0.99, 0.82, 0.63, 1.0),
	16: Color(0.97, 0.60, 0.60, 1.0),
	32: Color(0.88, 0.50, 0.69, 1.0),
	64: Color(0.68, 0.44, 0.87, 1.0),
	128: Color(0.48, 0.67, 0.88, 1.0),
	256: Color(0.35, 0.78, 0.62, 1.0),
	512: Color(0.28, 0.66, 0.48, 1.0),
	1024: Color(0.96, 0.77, 0.36, 1.0),
	2048: Color(0.93, 0.55, 0.20, 1.0), 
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
	
func slide_to(target_pos: Vector2, callback = null):
	var pos_in_px = Vector2(target_pos.x * size.x, target_pos.y * size.y)
	var tween := create_tween()
	tween.tween_property(self, "position", pos_in_px, 0.15).set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	tween.tween_callback(func (): 
		set_position_on_board(target_pos)
		if callback != null:
			callback.call()
	)
	return tween
