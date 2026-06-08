extends CharacterBody2D

# speed variables
var speed := 0.0

# gears
var gears = [
	{"speed_limit" : 10, 	"speed" : 100},	# 1
	{"speed_limit" : 20, 	"speed" : 100},	# 2
	{"speed_limit" : 35, 	"speed" : 100},	# 3
	{"speed_limit" : 60, 	"speed" : 100},	# 4
	{"speed_limit" : 90,		"speed" : 100},	# 5
	{"speed_limit" : 120,	"speed" : 150}	# 6
]
var gear = 1

var speed_limit := 300.0
var reverse_speed := -80.0

# brake variables
var ground_friction := 120.0
var brake_force := 300.0

# steering variables
var steer_speed := 2.0
var speed_required_for_steer := 5

func _physics_process(delta: float) -> void:
	movement(delta)
	move_and_slide()
	
func movement(delta) -> void:

	var current_gear = handle_gears()
	var gear  = gears[current_gear]
	print(velocity)
	if Input.is_action_pressed("accelerate"):
		speed = gear.speed #* delta
	elif Input.is_action_pressed("brake"):
		speed = move_toward(speed, 0.0, brake_force * delta)
	# when not accelerating or braking, apply friction of ground
	else:
		speed = move_toward(speed, 0.0, ground_friction * delta)
		
	speed = clamp(speed, reverse_speed, gear.speed_limit)
	
	var steer = Input.get_axis("steer_left", "steer_right")
	
	if abs(speed) > speed_required_for_steer:
		rotation += steer * steer_speed * delta
		
	velocity = Vector2.RIGHT.rotated(rotation) * speed
	
func handle_gears() -> int:
	if Input.is_action_just_pressed("gear_down"):
		if gear > 1:
			gear -= 1
	if Input.is_action_just_pressed("gear_up"):
		if gear < 6:
			gear += 1
	return gear - 1	# even though gears are 1-6, indexing is 0 based
