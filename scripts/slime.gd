extends Node2D

const SPEED = 60

@onready var ray_castright: RayCast2D = $AnimatedSprite2D/killzone/RayCastright
@onready var ray_castleft: RayCast2D = $AnimatedSprite2D/killzone/RayCastleft
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

var direction = 1
func _process(delta: float) -> void:
	
	if ray_castright.is_colliding():
		direction = -1
		animated_sprite.flip_h = true
	if ray_castleft.is_colliding():
		direction = 1
		animated_sprite.flip_h = false
	position.x += direction * SPEED * delta 
