extends CharacterBody2D

# acceleration variables
const SPEED = 10.0
var movement_input : Vector2
var SPEED_LIMIT : int = 300
var max_speed : Vector2

# braking variables
const BRAKING_SPEED = 10
var brake_duration : float = 0.5
var braking = 0
var ground_friction : int = 40

# 
var steer_speed = 5

# test
func _physics_process(delta: float) -> void:
	accelerate(delta)
	brake(delta)
	move_and_slide()

func accelerate(_delta: float) ->void:
	# brake = -1	acceleration = 1	no movement = 0
	var direction = Input.get_axis("brake", "accelerate")
	# steer_left = -1	steer_right = 1		no rotation = 0
	var angle = Input.get_axis("steer_left", "steer_right")

	var degrees
	var rotate_direction = 1 if Input.is_action_pressed("steer_right") else -1
	if Input.is_action_pressed("steer_right") or Input.is_action_pressed("steer_left"):
		degrees = rotation + steer_speed * rotate_direction * _delta
		rotation = rotate_toward(rotation, degrees, 0.5)
	
	if Input.is_action_pressed("accelerate"):
		degrees = rotation + steer_speed  * _delta
		#print("degrees: " + str(degrees))
		
		var dir : Vector2 = Vector2.from_angle(rotation)
		velocity += SPEED * dir 
		print(velocity)
		
		# limiting velocity to max speed
		max_speed = Vector2.ONE * SPEED_LIMIT
		velocity = clamp(velocity, -max_speed, max_speed)
		
		
	elif Input.is_action_just_released("accelerate"):
		velocity -= ground_friction * Vector2(1,0)
		velocity = clamp(velocity, Vector2.ZERO, velocity)

func brake(_delta: float) -> void:
	if Input.is_action_pressed("brake"):
		var tween = create_tween()
		tween.tween_property(self, "velocity", Vector2.ZERO, brake_duration)
		#velocity = Vector2.ZERO
		
		
