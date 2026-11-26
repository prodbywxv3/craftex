
extends StaticBody3D

@export var block_name: String = "Grass"
@export var block_id: int = 0

func _ready() -> void:
    name = block_name
