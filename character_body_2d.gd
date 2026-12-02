extends CharacterBody2D


const SPEED = 600.0
const JUMP_VELOCITY = -900.0
const AIR_CONTROL = 10
const BALLCONTROLDISTANCE = 100
var lastspeed: int
var BallPos: Vector2


func _ready() -> void:
	var lastspeed = 0
	var BallPos := Vector2(0, 0)
	
func _physics_process(delta: float) -> void:
	# Add the gravity.
	var Aim = Input.get_vector("AimLeft","AimRight","AimUp","AimDown")
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction and is_on_floor():
		velocity.x = direction * SPEED
	elif not is_on_floor():
		velocity.x = lastspeed + (AIR_CONTROL*direction)
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	
	lastspeed = velocity.x

	move_and_slide()

func PositionBall() -> Vector2:
	var Aim = Input.get_vector("AimLeft","AimRight","AimUp","AimDown")
	BallPos = Vector2($Marker2D.position.x+Aim.normalized(),
	$Marker2D.position.y+Aim.normalized())
	return BallPos
	pass
