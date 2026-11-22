class_name Arena3D
extends Node3D

####
const FLOOR_THICKNESS := 0.2
const WALL_HEIGHT := 0.8

@export var _floor: MeshInstance3D;
@export var _left_wall: MeshInstance3D;
@export var _right_wall: MeshInstance3D;
@export var _near_wall: MeshInstance3D;
@export var _far_wall: MeshInstance3D;

#输入：
func configure(width: int, depth: int) -> void:
	#在设置size的时候可以符合坐标对应关系
	var center_x : float = (width - 1) / 2.0
	var center_z : float = (depth - 1) / 2.0
	var wall_y : float = WALL_HEIGHT / 2.0
	
	# 放地板
	_place_box(
		_floor,
		Vector3(width, FLOOR_THICKNESS, depth),
		Vector3(center_x, -FLOOR_THICKNESS / 2.0, center_z)
	)
	
	# 墙！
	# 游戏可用场地为（1 ~ width - 2, 1 ~ depth - 2）
	# 宽和深是外边界
	_place_box(
		_left_wall,
		Vector3(1, WALL_HEIGHT, depth - 2),
		Vector3(0, wall_y, center_z)
	)
	
	#左右的depth设为depth - 2，让前后的wall占据corner的位置
	_place_box(
		_right_wall,
		Vector3(1, WALL_HEIGHT, depth - 2),
		Vector3(width - 1, wall_y, center_z)
	)
	
	_place_box(
		_near_wall,
		Vector3(width, WALL_HEIGHT, 1),
		Vector3(center_x, wall_y, depth - 1)
	)
	
	_place_box(
		_far_wall,
		Vector3(width, WALL_HEIGHT, 1),
		Vector3(center_x, wall_y, 0)
	)
	

#三个参数：对象、size、中心坐标
func _place_box(
	node: MeshInstance3D,
	size: Vector3,
	location: Vector3
) -> void:
	var box_mesh := node.mesh as BoxMesh
	#这个是引用？为什么要这样？
	
	if box_mesh == null:
		push_error("Missing BoxMesh: " + node.name)
		return
	
	box_mesh.size = size
	node.position = location
