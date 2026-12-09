extends Node3D

# Turn on Apple Vision Pro's XR mode when the scene starts.
func _ready() -> void:
	var xr := XRServer.find_interface("VisionOS")
	if xr and xr.initialize():
		get_viewport().use_xr = true
