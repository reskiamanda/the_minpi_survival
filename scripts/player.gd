extends CharacterBody2D

@export var speed := 120

var anim := ""

func _physics_process(delta):
	var input_vector = Vector2.ZERO
	input_vector.x = Input.get_action_strength("move_right") - Input.get_action_strength("move_left")
	input_vector.y = Input.get_action_strength("move_down") - Input.get_action_strength("move_up")
	input_vector = input_vector.normalized()
	
	velocity = input_vector * speed
	
	# --- BATAS LAYAR ---
	# KODE DI BAWAH INI TELAH DIHAPUS/DIKOMENTARI KARENA MENGUNCI KARAKTER DI TEPI LAYAR:
	# var screen_size = get_viewport_rect().size
	# position.x = clamp(position.x, 0, screen_size.x)
	# position.y = clamp(position.y, 0, screen_size.y)
	
	# Karakter kini bebas bergerak hingga menabrak collision labirin
	move_and_slide()

	_update_animation(input_vector)

	

func _update_animation(dir: Vector2):
	var sprite = $PlayerAnim

	if dir == Vector2.ZERO:
		if anim != "idle":
			anim = "idle"
			sprite.play("idle")
		return

	if abs(dir.x) > abs(dir.y):
		if dir.x > 0:

			sprite.flip_h = false
			if anim != "walk_right":
				anim = "walk_right"
				sprite.play("walk_right")
		else:
			sprite.flip_h = true
			if anim != "walk_left":
				anim = "walk_left"
				sprite.play("walk_left")
		return
	if dir.y > 0:
		if anim != "walk_down":
			anim = "walk_down"
			sprite.play("walk_down")
	else:
		if anim != "walk_up":
			anim = "walk_up"
			sprite.play("walk_up")
