extends CanvasLayer

@onready var color_rect: ColorRect = $ColorRect

@export var duration:float = 0.6

func change_scene(target_path: String) -> void:
	# Block mouse clicks while transitioning
	color_rect.mouse_filter = Control.MOUSE_FILTER_STOP
	
	# 1. Close the circle (shrink from 1.05 to 0.0)
	var tween_close = create_tween()
	tween_close.tween_property(color_rect.material, "shader_parameter/circle_size", 0.0, duration)
	await tween_close.finished
	
	# 2. Switch the scene while screen is black
	get_tree().change_scene_to_file(target_path)
	
	# 3. Open the circle (expand from 0.0 back to 1.05)
	var tween_open = create_tween()
	tween_open.tween_property(color_rect.material, "shader_parameter/circle_size", 1.05, duration)
	await tween_open.finished
	
	# Re-enable mouse clicks
	color_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
