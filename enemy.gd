extends CharacterBody2D

@export var SPEED := 20
@export var KNOCKBACK := 120

var _target : Player

func _physics_process(delta: float) -> void:
	if _target:
		# walk towards to follow target with SPEED px/tick
		var direction = position.direction_to(_target.position)
		velocity = direction * SPEED
	else:
		# nothing to follow: stand still
		velocity = Vector2.ZERO
	
	move_and_slide()


func _on_area_2d_body_entered(body: Node2D) -> void:
	print("body entered")
	# only follow the player, not other bodies like the TileMap
	if body is Player:
		_target = body


func _on_area_2d_body_exited(body: Node2D) -> void:
	print("body exited")
	# only lose focus if the current target left the activation range
	if body == _target:
		_target = null


func _on_damage_range_body_entered(body: Node2D) -> void:
	if body is Player:
		body.apply_knockback(global_position, KNOCKBACK)
		
