extends Control

@export var max_life : int = 3

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func set_life(lifepoint : int):
		_toggle_visibility(max_life, false)
		_toggle_visibility(lifepoint, true)
		

func _toggle_visibility(num : int, visibility : bool):
	for i in num:
		var node_name = "HBoxContainer/TextureRect" + str(i + 1)
		var node = get_node(node_name)
		if node:
			node.visible = visibility
