
extends Node

func _ready() -> void:
    # Keyboard movement
    add_key("move_left", KEY_A)
    add_key("move_right", KEY_D)
    add_key("move_forward", KEY_W)
    add_key("move_back", KEY_S)

    # Arrow key alternatives
    add_key("move_left", KEY_LEFT)
    add_key("move_right", KEY_RIGHT)
    add_key("move_forward", KEY_UP)
    add_key("move_back", KEY_DOWN)

    # Jump
    add_key("jump", KEY_SPACE)

    # Controller movement
    add_axis("move_left", JOY_AXIS_LEFT_X, -1.0)
    add_axis("move_right", JOY_AXIS_LEFT_X, 1.0)
    add_axis("move_forward", JOY_AXIS_LEFT_Y, -1.0)
    add_axis("move_back", JOY_AXIS_LEFT_Y, 1.0)

    # Controller jump
    var jump_button := InputEventJoypadButton.new()
    jump_button.button_index = JOY_BUTTON_A
    InputMap.action_add_event("jump", jump_button)


func add_key(action: StringName, key: Key) -> void:
    var event := InputEventKey.new()
    event.physical_keycode = key

    if not InputMap.action_has_event(action, event):
        InputMap.action_add_event(action, event)


func add_axis(action: StringName, axis: JoyAxis, direction: float) -> void:
    var event := InputEventJoypadMotion.new()
    event.axis = axis
    event.axis_value = direction

    InputMap.action_add_event(action, event)
