extends AnimatedSprite2D

	
func rotate_player() -> void:
	# Flip direction matches movement (defaults to clockwise/right)
	var spin_dir: float
	if scale.x < 0:
		spin_dir = -1.0
	else:
		spin_dir = 1.0
	
	# Reset rotation so multiple jumps stay clean
	rotation = 0.0
	
	var tween := create_tween()
	# TAU is 2 * PI (360 degrees in radians)
	tween.tween_property(self, "rotation", TAU * spin_dir, 0.45)\
		.set_trans(Tween.TRANS_SINE)\
		.set_ease(Tween.EASE_OUT)
