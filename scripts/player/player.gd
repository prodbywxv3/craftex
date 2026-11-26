
extends CharacterBody3D

# Movement settings
@export var move_speed: float = 5.0
@export var jump_strength: float = 4.5

# Gravity
var gravity: float = 9.8

func _physics_process(delta: float) -> void:
    # Apply gravity
    if not is_on_floor():
        velocity.y -= gravity * delta

    # Read movement input
    var input_dir := Input.get_vector(
        "move_left",
        "move_right",
        "move_forward",
        "move_back"
    )

    # Convert input into world direction
    var direction := (transform.basis * Vector3(
        input_dir.x,
        0,
        input_dir.y
    )).normalized()

    # Move player
    if direction:
        velocity.x = direction.x * move_speed
        velocity.z = direction.z * move_speed
    else:
        velocity.x = move_toward(velocity.x, 0, move_speed)
        velocity.z = move_toward(velocity.z, 0, move_speed)

    # Jump
    if Input.is_action_just_pressed("jump") and is_on_floor():
        velocity.y = jump_strength

    move_and_slide()
