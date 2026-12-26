extends Node2D

@onready var timer: Timer = $Timer
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var audio_stream_player_2d_2: AudioStreamPlayer2D = $AudioStreamPlayer2D2

var object_scene: PackedScene = preload("res://Scenes/shrooms.tscn")
@export var timer_down: float = 0.01

signal add_lives(score: int)

var plus_points = 10
var plus_score = 10
var plus_lives = 1
var remove_rectangle: Array[Rect2] = [
	Rect2(0, 0, 400, 200),
	Rect2(850, 0, 302, 200),
	Rect2(730, 448, 422, 200)]
	
func _on_timer_timeout() -> void:
	spawn()
	timer.start(timer.wait_time - timer_down)
	
func spawn() -> Node2D:
	
	var size_screen = get_viewport_rect().size
	var random_x = randf_range(0.0, size_screen.x)
	var random_y = randf_range(0.0, size_screen.y)
	print ("toto")
	var instance = object_scene.instantiate()
	instance.position = Vector2(random_x, random_y)
	while remove_rectangle[0].has_point(instance.position) or remove_rectangle[1].has_point(instance.position) or remove_rectangle[2].has_point(instance.position):
		instance.position = Vector2(randf_range(0, size_screen.x), randf_range(0, size_screen.y))
	add_child(instance)
	instance.add_points.connect($HUD.new_points)
	instance.add_to_group("mushrooms")
	delete_spawn(instance)
	return(instance)
	
func delete_spawn(instance):
	await get_tree().create_timer(5).timeout	
	if is_instance_valid(instance):
		instance.queue_free()
		add_lives.emit(plus_lives)
		audio_stream_player_2d.play()

func _ready() -> void:
	add_lives.connect($HUD.new_lives)
	$HUD.start_game.connect(on_start_game)
	$HUD.game_ended.connect(on_game_over)
	play_music()

func on_start_game() -> void:
	_on_timer_timeout()
	
func on_game_over():
	timer.stop()
	delete_spawn_end()

func delete_spawn_end():
	for instance in get_tree().get_nodes_in_group("mushrooms"):
		instance.queue_free()

func play_music():
	for i in range (100):
		audio_stream_player_2d_2.play()
		await audio_stream_player_2d_2.finished
