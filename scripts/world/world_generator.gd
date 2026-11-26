
extends Node3D

@export var world_width: int = 16
@export var world_depth: int = 16

@export var grass_block: PackedScene
@export var dirt_block: PackedScene

func _ready() -> void:
    generate_world()

func generate_world() -> void:
    for x in range(world_width):
        for z in range(world_depth):
            # Create the grass surface
            var grass = grass_block.instantiate()
            grass.position = Vector3(x, 0, z)
            add_child(grass)

            # Create dirt underneath
            for y in range(-3, 0):
                var dirt = dirt_block.instantiate()
                dirt.position = Vector3(x, y, z)
                add_child(dirt)
