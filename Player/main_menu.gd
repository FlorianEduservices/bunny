extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$VBoxContainer/PlayButton.connect("pressed", _on_play)
	$VBoxContainer/QuitButton.connect("pressed", _on_quit)

func _on_play():
	get_tree().change_scene_to_file("res://Levels/Locomotion.tscn")

func _on_quit():
	get_tree().quit()
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
