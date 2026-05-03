extends Camera3D

@export var sensitivity: float = 0.25
@export var default_speed: float = 50.0
@export var fast_speed: float = 200.0

var rotation_x: float = 0.0
var rotation_y: float = 0.0

func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _input(event):
	if event is InputEventMouseMotion:
		rotation_x -= event.relative.y * sensitivity
		rotation_y -= event.relative.x * sensitivity
		rotation_x = clamp(rotation_x, -90, 90)
		
		transform.basis = Basis.from_euler(Vector3(deg_to_rad(rotation_x), deg_to_rad(rotation_y), 0))

	if event.is_action_pressed("ui_cancel"):
		if Input.get_mouse_mode() == Input.MOUSE_MODE_CAPTURED:
			Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
		else:
			Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _process(delta):
	var move_speed = default_speed
	if Input.is_key_pressed(KEY_SHIFT):
		move_speed = fast_speed
		
	var direction = Vector3.ZERO
	if Input.is_key_pressed(KEY_W): direction -= transform.basis.z
	if Input.is_key_pressed(KEY_S): direction += transform.basis.z
	if Input.is_key_pressed(KEY_A): direction -= transform.basis.x
	if Input.is_key_pressed(KEY_D): direction += transform.basis.x
	if Input.is_key_pressed(KEY_E): direction += transform.basis.y
	if Input.is_key_pressed(KEY_Q): direction -= transform.basis.y
	
	position += direction.normalized() * move_speed * delta
