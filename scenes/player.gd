extends CharacterBody3D

const SPEED : float = 10.0


var dir : float
var gravity: float = ProjectSettings.get_setting("physics/3d/default_gravity")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	dir = Input.get_axis("Left", "Right")
	velocity.x = lerpf(velocity.x, SPEED * dir, 15 * delta)
	
	# gravity
	if not is_on_floor():
		velocity.y -= gravity * delta
	
	move_and_slide()
