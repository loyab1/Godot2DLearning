extends Node2D

#Can Edit the Value in the Inspector window
@export var health = 0
@export var speed = 100
var screen_size
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	screen_size = get_viewport_rect().size
	
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var velocity = Vector2.ZERO
	
	# The player's movement vector.
	if Input.is_action_pressed("move_right"):
		velocity.x += 1
	if Input.is_action_pressed("move_left"):
		velocity.x -= 1
		
	if Input.is_action_pressed("move_up"):
		velocity.y -= 1
	if Input.is_action_pressed("move_down"):
		velocity.y += 1
	
	#Flips Sprite Based on Direction Player Walks
	if velocity.x < 0:
		$CharacterBody2D/AnimatedSprite2D.flip_h = true
	elif velocity.x > 0:
		$CharacterBody2D/AnimatedSprite2D.flip_h = false
	if velocity.y < 0:
		$CharacterBody2D/AnimatedSprite2D.animation = "movingUp"
			
	if velocity.length() > 0:
		velocity = velocity.normalized() * speed
	else:
		$CharacterBody2D/AnimatedSprite2D.animation = "default"
		
	
		
	position += velocity * delta
	position = position.clamp(Vector2.ZERO, screen_size)
	
	
