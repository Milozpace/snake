extends Node3D

@export var _arena: Arena3D;
var block_scene: PackedScene = preload("res://block.tscn")

func _ready() -> void:
	#测试代码
	var block1: MeshInstance3D = block_scene.instantiate()
	block1.position = Vector3(20.0, 0.5, 10.0)
	add_child(block1)
	

func configure_world(width: int, depth: int) -> void:
	_arena.configure(width, depth)
