extends Node3D

@export var _arena : Arena3D;

func configure_world (width: int, depth:int) ->void:
	_arena.configure(width, depth)
