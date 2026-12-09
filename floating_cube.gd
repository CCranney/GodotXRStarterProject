extends Area3D

# How big the circle is (in meters) and how fast the cube goes around it.
@export var radius := 0.2
@export var speed := 1.0

var center: Vector3
var angle := 0.0
var touched := false


func _ready() -> void:
	# The cube circles around the spot where you placed it in the editor.
	center = position


func _physics_process(delta: float) -> void:
	# Stop moving while a hand is touching the cube.
	if touched:
		return
	angle += speed * delta
	position = center + Vector3(cos(angle), sin(angle), 0) * radius


# These two functions are connected to the cube's area_entered and
# area_exited signals (see the Node > Signals tab in the editor).
func _on_area_entered(_area: Area3D) -> void:
	touched = true


func _on_area_exited(_area: Area3D) -> void:
	touched = false
