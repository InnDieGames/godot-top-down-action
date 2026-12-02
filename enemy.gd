extends CharacterBody2D

var _target : Player

func _physics_process(delta: float) -> void:
	if _target:
		var direction = position.direction_to(_target.position)
		velocity = direction * 40
	else:
		velocity = Vector2.ZERO
	
	move_and_slide()


func _on_area_2d_body_entered(body: Node2D) -> void:
	print("entered")
	if body is Player:
		_target = body


func _on_area_2d_body_exited(body: Node2D) -> void:
	print("exited")
	if body == _target:
		_target = null


		
