extends CharacterBody2D

@export var speed := 120.0
@onready var anim := $AnimatedSprite2D

var direction := Vector2.ZERO
var last_direction := "down"

func _physics_process(_delta):
	direction = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = direction.normalized() * speed
	move_and_slide()

	update_animation()

func update_animation():
	if direction == Vector2.ZERO:
		anim.play("idle_")
		return

	if abs(direction.x) > abs(direction.y):
		last_direction = "side"
		anim.flip_h = direction.x < 0
		anim.play("walk_side")
	else:
		if direction.y < 0:
			last_direction = "up"
			anim.play("walk_up")
		else:
			last_direction = "down"
			anim.play("walk_down")
