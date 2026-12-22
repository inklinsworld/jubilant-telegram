extends CharacterBody2D

@onready var pivot: Node2D = $Node2D
var aim_dir
var aimed_enemy: Enemy

func _process(delta):
	aim_dir = (get_global_mouse_position() - global_position).normalized()
	pivot.look_at(get_global_mouse_position())

func _physics_process(delta):
	if Input.is_action_just_pressed("m1"):
		punch()
	var input = Input.get_vector("left", "right", "up", "down")
	if input:
		velocity = input * 500
	else:
		velocity = Vector2.ZERO
	move_and_slide()

func punch():
	print("punched")
	print(aim_dir)
	if aimed_enemy:
		aimed_enemy.queue_free()

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body is Enemy:
		aimed_enemy = body
