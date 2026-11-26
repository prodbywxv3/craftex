
extends CharacterBody3D

# Movement settings
@export var move_speed: float = 5.0
@export var jump_strength: float = 4.5

# Gravity
var gravity: float = 9.8
@export var mouse_sensitivity: float = 0.002
@onready var head: Node3D = $Head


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

func _ready() -> void:
    Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


func _unhandled_input(event: InputEvent) -> void:
    if event is InputEventMouseMotion:
        rotate_y(-event.relative.x * mouse_sensitivity)
        head.rotate_x(-event.relative.y * mouse_sensitivity)
        head.rotation.x = clampf(head.rotation.x, -1.5, 1.5)

    if event.is_action_pressed("ui_cancel"):
        Input.mouse_mode = Input.MOUSE_MODE_VISIBLE

    if event is InputEventMouseButton and event.pressed:
        Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

