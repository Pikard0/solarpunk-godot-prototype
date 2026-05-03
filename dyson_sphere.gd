extends MeshInstance3D

@export var rotation_speed: float = 0.02

func _process(delta):
	rotate_y(rotation_speed * delta)
