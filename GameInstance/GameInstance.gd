extends Node

#var LastCheckpoint : Checkpoint
var LastCheckpoint : Vector3

func RestorePosition(node : Node3D):
	if not LastCheckpoint.is_zero_approx():
		node.position = LastCheckpoint + Vector3(0, 2, 0)
