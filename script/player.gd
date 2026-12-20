extends CharacterBody2D


@export var SPEED : float = 200.0
@export var JUMP_VELOCITY = -100.0

func _physics_process(_delta):
	var direction = Input.get_vector(
		"ui_left",
		"ui_right",
		"ui_up",
        "ui_down"
	)

	velocity = direction * SPEED
	move_and_slide()

	if direction.length() > 0:
		$AnimatedSprite2D.play("run")
	else:
		$AnimatedSprite2D.play("idel")
		
	
