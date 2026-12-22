class_name Walker
extends Node

var pos := Vector2.ZERO
var dir := Vector2.DOWN
var step_history = []
var border = Rect2()
var steps_since_last_turn = 0

func _init(start_pos, new_border):
	assert(new_border.has_point(start_pos))
	pos = start_pos
	step_history.append(pos)
	border = new_border

func walk(steps, steps_before_turn: int = 4):
	create_room(pos)
	for i in steps:
		if steps_since_last_turn >= steps_before_turn:
			change_dir()
		if step():
			step_history.append(pos)
		else:
			change_dir()
	return step_history

func step():
	var target_pos = pos + dir
	if border.has_point(target_pos):
		steps_since_last_turn += 1
		pos = target_pos
		return true
	else:
		return false

func change_dir():
	create_room(pos)
	steps_since_last_turn = 0
	var dirs = [Vector2.RIGHT, Vector2.UP, Vector2.LEFT, Vector2.DOWN]
	dirs.erase(dir)
	dirs.shuffle()
	if dirs != []:
		dir = dirs[0]
	else:
		queue_free()
		print("connection terminated.")
	dirs.pop_front()
	while not border.has_point(Vector2(pos + dir)) and dirs != []:
		dir = dirs[0]
		dirs.pop_front()

func create_room(position):
	var size = Vector2((randi() % 4) + 3, (randi() % 4) + 3)
	var top_corner = (pos - size/2).floor()
	for x in size.x:
		for y in size.y:
			var new_step = top_corner + Vector2(x, y)
			if border.has_point(new_step):
				step_history.append(new_step)
