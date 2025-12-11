extends CharacterBody2D

@export var speed: float = 80.0
@export var chase_speed: float = 120.0

enum State {IDLE, CHASE}
var current_state = State.IDLE

@onready var sprite = $AnimatedSprite2D
var target: CharacterBody2D = null


func _ready():
	start_idle()

func _physics_process(delta):
	match current_state:
		State.IDLE:
			velocity = Vector2.ZERO
		
		State.CHASE:
			if target != null and is_instance_valid(target):
				chase_target()
			else:
				start_idle()

	move_and_slide()
	
	_update_animation()

func start_idle():
	current_state = State.IDLE
	velocity = Vector2.ZERO

func start_chase():
	current_state = State.CHASE

func chase_target():
	var direction_to_target = (target.global_position - global_position).normalized()
	
	velocity = direction_to_target * chase_speed
	
	if velocity.x != 0:
		sprite.flip_h = (velocity.x < 0)

func _update_animation():
	if velocity.length() > 0:
		sprite.play("walk")
	else:
		sprite.play("idle")


func _on_DetectionArea_body_entered(body):
	if body.is_in_group("player"):
		target = body
		start_chase()

func _on_DetectionArea_body_exited(body):
	if body.is_in_group("player"):
		target = null
		start_idle()

func _on_HitBox_body_entered(body):
	if body.is_in_group("player"):
		get_tree().reload_current_scene()
