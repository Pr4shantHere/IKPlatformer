extends CharacterBody3D

const SPEED : float = 10.0


var dir : float

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	dir = Input.get_axis("Left", "Right")
	
	velocity = Vector3(lerpf(velocity.x, SPEED * dir, 15 * delta), velocity.y, 0)
	
	move_and_slide()
