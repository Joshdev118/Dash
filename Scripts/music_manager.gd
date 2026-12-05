extends AudioStreamPlayer

func play_music(music_stream: AudioStream, volume_db: float = 0.0) -> void:
	# Prevent the track from restarting if it is already playing
	if stream == music_stream and playing:
		return
		
	stream = music_stream
	self.volume_db = volume_db
	play()

func stop_music() -> void:
	stop()
