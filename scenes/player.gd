extends CharacterBody3D

@export var SPEED : float = 10.0
@export var JUMP : float = 16.0

var dir : float
var gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")

@onready var jumpBufferingTimer = $Timers/JumpBufferingTimer
var coyoteTimer : float = 0.25
var currentCoyoteTimer : float = 0
var jumping : bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	dir = Input.get_axis("Left", "Right")
	# doing this shenanigan to make movement in air less snappy
	if is_on_floor():
		velocity.x = SPEED * dir
	else:
		velocity.x = lerpf(velocity.x, SPEED * dir, 5 * delta)
	
	# gravity
	if is_on_floor() == false:
		if velocity.y >= 0:
			velocity.y = lerpf(velocity.y, -3.0, 5*delta)
		elif velocity.y < 0:
			velocity.y -= gravity * delta * 10
			currentCoyoteTimer -= delta
	else:
		jumping = false
	
	if velocity.y > 0:
		jumping = true
	
	if Input.is_action_just_pressed("Space"):
		jumpBufferingTimer.start()
		if currentCoyoteTimer > 0.0 && jumping == false:
			jump()
		
	if (is_on_floor() && jumpBufferingTimer.is_stopped() == false):
		jump()

	move_and_slide()


func jump():
	velocity.y = JUMP
	jumpBufferingTimer.stop()
	currentCoyoteTimer = coyoteTimer


# movement in air should be a little restrictive
# velocity should be preserved, like velocity / direction before the jump should be preserved
