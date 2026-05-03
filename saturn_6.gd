extends MeshInstance3D

@export var rotation_speed: float = 2.8

func _process(delta):
	rotate_y(rotation_speed * delta)
