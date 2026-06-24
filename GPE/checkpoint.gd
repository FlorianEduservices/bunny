extends Area3D
class_name Checkpoint

#func RestorePosition(node : Node3D):
#	node.position = position + Vector3(0, 5, 0)

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	if GameInstance.LastCheckpoint == self.position:
		$Star.visible = true


func _process(delta: float) -> void:
	#pass
	if GameInstance.LastCheckpoint == self.position:
		$Star.visible = true
	else:
		$Star.visible = false

func _on_body_entered(body : Node3D):
	if body is CharacterBody3D and body.is_in_group("player"):
		GameInstance.LastCheckpoint = self.position
		$Star.visible = true
