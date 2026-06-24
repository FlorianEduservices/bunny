extends CharacterBody3D


const SPEED = 5.0
const JUMP_VELOCITY = 10.5
var was_in_air: bool = false

var lifepoint = 3;
var impulse : Vector3
var allow_input = true

signal on_land

func damage():
	lifepoint -= 1
	$Hud.set_life(lifepoint)
	
	if lifepoint <= 0:
		#$CollisionShape3D.disabled = true
		allow_input = false
		$Character.get_node("AnimationTree").set("parameters/conditions/death", true)
		await get_tree().create_timer(3.0).timeout
		get_tree().reload_current_scene()
	else:
		_impulse_back()
	
		allow_input = false
		#await get_tree().create_timer(0.3).timeout
		await on_land
		allow_input = true

func _process(delta: float) -> void:
	if position.y < -20:
		get_tree().reload_current_scene()

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * 2 * delta

	# Handle jump.
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		$Character.get_node("AnimationTree").set("parameters/conditions/jump", true)
	else:
		$Character.get_node("AnimationTree").set("parameters/conditions/jump", false)
		

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	
	if not impulse.is_zero_approx():
		velocity += impulse
		impulse = Vector3.ZERO
		#impulse *= 0.1
	
	if allow_input:
		if direction:
			velocity.x = direction.x * SPEED
			#velocity.z = direction.z * SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)
			#velocity.z = move_toward(velocity.z, 0, SPEED)
		


	if velocity.x > 0:
		$Character.rotation.y = 90
	elif velocity.x < 0:
		$Character.rotation.y = -90 
	else:
		$Character.rotation.y = 0 

	$Character.get_node("AnimationTree").set("parameters/conditions/running", velocity.x != 0 and is_on_floor())
	$Character.get_node("AnimationTree").set("parameters/conditions/idle", velocity.x == 0 and is_on_floor())
	move_and_slide()
	
	if was_in_air and is_on_floor():
		_on_land()
	else:
		$Character.get_node("AnimationTree").set("parameters/conditions/land", false)
	was_in_air = not is_on_floor()
		
func _on_land():
	on_land.emit()
	$Character.get_node("AnimationTree").set("parameters/conditions/land", true)
	#$Character.get_node("AnimationTree").travel();

func _impulse_back():
	var backward_direction = -$Character.transform.basis.z
	impulse.x = backward_direction.x * 18
	#impulse.x = 12
	#velocity.z = backward_direction.z
	impulse.y = 8
