extends CharacterBody3D

# movement related stuff
@export var SPEED : float = 10.0
@export var JUMP : float = 16.0

var dir : float
var gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")

@onready var jumpBufferingTimer = $Timers/JumpBufferingTimer
var coyoteTimer : float = 0.35
var currentCoyoteTimer : float = 0
var jumping : bool = false

# aiming gun related stuff
@onready var camera : Camera3D = get_tree().get_first_node_in_group("camera")
var mousePosition : Vector3
@onready var gun : Node3D = $Gun

func _ready() -> void:
	pass # Replace with function body.


func _physics_process(delta: float) -> void:
	
	dir = Input.get_axis("Left", "Right")
	# BASIC MOVEMENT TECH-----
	# doing this shenanigan to make movement in air less snappy
	if is_on_floor():
		velocity.x = SPEED * dir
	else:
		velocity.x = lerpf(velocity.x, SPEED * dir, 6 * delta)

	# gravity
	if is_on_floor() == false:
		if velocity.y >= 0:
			velocity.y = lerpf(velocity.y, -3.0, 5*delta)
		elif velocity.y < 0:
			velocity.y -= gravity * delta * 7
			currentCoyoteTimer -= delta
	else:
		jumping = false
	if velocity.y > 0:
		jumping = true

	# jumping
	if Input.is_action_just_pressed("Space"):
		jumpBufferingTimer.start()
		if currentCoyoteTimer > 0.0 && jumping == false:
			jump()
	if (is_on_floor() && jumpBufferingTimer.is_stopped() == false):
		jump()
	move_and_slide()

	# rotating gun
	mousePosition = camera.mousePos3D
	var mousePosUnitVector = mousePosition.normalized()
	var angle = atan2(mousePosUnitVector.y, mousePosUnitVector.x)
	gun.rotation.z = angle
	

func jump():
	velocity.y = JUMP
	jumpBufferingTimer.stop()
	currentCoyoteTimer = coyoteTimer
