extends AudioStreamPlayer

@export var bpm = 160
@export var song_offset_seconds: float = 0.0
var beat := 0.0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var song_time := get_playback_position()
	song_time += AudioServer.get_time_since_last_mix()
	song_time -= AudioServer.get_output_latency()
	song_time -= song_offset_seconds
	beat = song_time * bpm / 60
