extends Camera3D

@export var followSpeed : float = 10

@onready var player : Node3D = get_tree().get_first_node_in_group("player")

var offset : Vector3 = Vector3(0, 3.579, 15.0)
var targetPosition : Vector3

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	# look ahead
	offset.x = lerpf(offset.x, player.dir * 3, 1.2 * delta)
	
	targetPosition = player.position + offset
	position = Vector3(
		lerpf(position.x, targetPosition.x, followSpeed * delta),
		lerpf(position.y, targetPosition.y, followSpeed / 5 * delta), # slow follow on y axis
		offset.z
	)
