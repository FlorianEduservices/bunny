extends CharacterBody3D


const SPEED = 1
const JUMP_VELOCITY = 4.5

var direction = Vector3(1, 0, 0)

func _ready() -> void:
	$DeathArea3D.body_entered.connect(_on_body_entered_deathzone)
	$KillArea3D.body_entered.connect(_on_body_entered_killzone)
	

func _process(delta: float) -> void:
	if not $RayCastPlusX.is_colliding():
		direction = Vector3(-1, 0, 0)
		$MonsterArmature.rotation.y = 90
	if not $RayCastMinusX.is_colliding():
		direction = Vector3(1, 0, 0)
		$MonsterArmature.rotation.y = -90

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	#if Input.is_action_just_pressed("ui_accept") and is_on_floor():
	#	velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	#var input_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	#var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction and is_on_floor():
		velocity.x = direction.x * SPEED
		#velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		#velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()
	
func _on_body_entered_deathzone(body : Node3D):
		if body.is_in_group("player"):
			queue_free()

func _on_body_entered_killzone(body : Node3D):
	if body.is_in_group("player"):
		#get_tree().reload_current_scene()
		body.damage()
