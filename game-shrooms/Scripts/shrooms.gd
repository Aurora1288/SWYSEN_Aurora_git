extends Area2D

@export var character: CharacterBody2D
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D

signal add_points(score: int)
signal add_score(score: int)

var plus_points = 10
var plus_points_score = 10
var tween: Tween = create_tween()
var speed = 300
var direction = 1
var start: float

func _ready() -> void:
	start = position.x
	changing_color()

func _process(delta: float) -> void:
	await get_tree().create_timer(3).timeout
	position.x += speed * direction * delta
	if position.x >= start + 10:
		direction = -1
	elif position.x <= start:
		direction = 1

func changing_color():
	tween.tween_property(self, "modulate", Color.RED, 5)

func _on_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D: 
		add_points.emit(plus_points)
		add_score.emit(plus_points_score)
		visible = false
		queue_free()
	audio_stream_player_2d.play()
	await audio_stream_player_2d.finished
		
