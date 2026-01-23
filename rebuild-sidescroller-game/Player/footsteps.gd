extends AudioStreamPlayer2D

@export var debug_mode: bool = false
@export var metal_sound: AudioStream
@export var default_sound: AudioStream
@export var wood_sound: AudioStream

func play_footstep_sound(material_type: int) -> void:
	match material_type:
		0:	
			#Default Sound
			if self.is_playing() && self.get_stream() == default_sound:
				return
			self.set_stream(default_sound)
			self.play()
			debug_msg()
			pass
		1:
			#Metal Sound
			if self.is_playing() && self.get_stream() == metal_sound:
				return
			self.set_stream(metal_sound)
			self.play()
			debug_msg()
		2:
			#Wood Sound
			if self.is_playing() && self.get_stream() == wood_sound:
				return
			self.set_stream(wood_sound)
			self.play()
			debug_msg()
			pass
		_:
			debug_msg()
			pass


func debug_msg():
	if debug_mode:
		var soundfile = self.get_stream().resource_path
		print("Sound: ", soundfile, " is playing:", self.is_playing(), )	
