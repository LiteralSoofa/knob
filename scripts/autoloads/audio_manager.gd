extends Node


func create_player(stream: AudioStream, max_polyphony: int = 5) -> AudioStreamPlayer:
	var player := AudioStreamPlayer.new()
	player.stream = stream
	player.max_polyphony = max_polyphony
	add_child(player)
	
	return player
