extends CharacterBody2D # 8 direcciones sin diagonales sprite

var speed = 100.0
var anim_mov = Vector2.DOWN
var direction = Vector2.DOWN

@onready var sprite = $AnimatedSprite2D

func _physics_process(delta: float) -> void:
	var move = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	direction = move if move != Vector2.ZERO else direction
	
	anim_mov = move 
	velocity = move * speed
	move_and_slide()

func _process(delta: float) -> void:
	var anim_type = "idle"
	if anim_mov != Vector2.ZERO:
		anim_type = "walk"
	
	sprite.flip_h = false if direction.x > 0.0 else true
	
	match direction:
		Vector2.RIGHT, Vector2.LEFT:
			sprite.play(anim_type + "_side")
		Vector2.DOWN:
			sprite.play(anim_type + "_front")
		Vector2.UP:
			sprite.play(anim_type + "_back")
		_:
			sprite.play( anim_type + "_side" )
