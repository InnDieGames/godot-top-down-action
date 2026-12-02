extends CharacterBody2D
class_name Player

@export var speed = 70
@export var knockback_recovery := 300.0

var _knockback := Vector2.ZERO

func _physics_process(delta: float) -> void:
	# to apply the knockback only for a short time,
	# 'subtract' knockback_recovery every tick. 
	_knockback = _knockback.move_toward(
		Vector2.ZERO, knockback_recovery * delta)
	
	var input_direction = Input.get_vector(
		"ui_left", "ui_right", "ui_up", "ui_down")
		
	velocity = input_direction * speed
	velocity += _knockback
	move_and_slide()

func apply_knockback(from_pos: Vector2, force: float) -> void:
	# the direction should point away from the from_pos
	var direction = from_pos.direction_to(global_position)
	# scale by the given force
	_knockback = direction * force
