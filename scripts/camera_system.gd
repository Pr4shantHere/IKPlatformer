extends Camera3D

@export var followSpeed : float = 10

@onready var player : Node3D = get_tree().get_first_node_in_group("player")

var offset : Vector3 = Vector3(0, 3.579, 15.0)
var targetPosition : Vector3

var dropPlane : Plane = Plane(Vector3(0, 0, 0), Vector3(1, 0, 0), Vector3(0, 1, 0)) # creating a plane containing 3 given points 
var mousePos3D : Vector3
var mousePos2D : Vector2 # position of mouse on the canvas

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	# look ahead
	offset.x = lerpf(offset.x, player.dir * 3, 1.2 * delta)
	
	targetPosition = player.position + offset
	
	# follow
	position = Vector3(
		lerpf(position.x, targetPosition.x, followSpeed * delta),
		lerpf(position.y, targetPosition.y, followSpeed / 5 * delta), # slow follow on y axis
		offset.z
	)
	
	mousePos2D = get_viewport().get_mouse_position()
	mousePos3D = dropPlane.intersects_ray(project_ray_origin(mousePos2D), project_ray_normal(mousePos2D))
	$"../sphere".position = mousePos3D
