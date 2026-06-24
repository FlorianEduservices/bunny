extends AnimatableBody3D

@export var speed: float = 1.0
@export var distance: float = 2.0

var start_position: Vector3
var time: float = 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	start_position = global_position


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	time += delta * speed
	var offset_x = sin(time) * distance
	global_position = start_position + Vector3(offset_x, 0, 0)
