extends CanvasLayer

@onready var label_score: Label = $LabelScore
@onready var label_lives: Label = $LabelLives
@onready var button_start: Button = $Menu/ButtonStart
@onready var button_difficulty: Button = $Menu/ButtonDifficulty
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var label_best_score: Label = $LabelBestScore
@onready var audio_stream_player_2d_2: AudioStreamPlayer2D = $"../AudioStreamPlayer2D2"
@onready var label_game_over: Label = $MenuGameOver/LabelGameOver
@onready var button_back_to_main_menu: Button = $MenuGameOver/ButtonBackToMainMenu
@onready var menu_game_over: VBoxContainer = $MenuGameOver
@onready var menu: VBoxContainer = $Menu
@onready var label_message: Label = $LabelMessage


signal start_game()
signal game_ended()

var total_lives = 4
var total_points = 0
var best_score_save: saves = saves.load_or_create()

enum the_message {
	KILL,
	CONTINUE,
	HURRY
}

func show_message(message: the_message):
	match message:
		the_message.KILL:
			$LabelMessage.text = "Kill the shrooms!"
		the_message.CONTINUE:
			$LabelMessage.text = "Continue!"
		the_message.HURRY:
			$LabelMessage.text = "Hurry up!"


func _on_button_start_pressed() -> void:
	menu.hide ()
	start_game.emit()

func new_points(points = 0):
	total_points += points
	label_score.text = "Score: " + str(total_points)
	print("tata")
	new_best_score()
	if total_points > 0 and total_lives != 1:
		show_message(the_message.CONTINUE)
	if total_points == 0:
		show_message(the_message.KILL)
	

func new_lives(points = 1):
	total_lives -= points
	if total_lives == 1:
		show_message(the_message.HURRY)
	label_lives.text = "Lives: " + str(total_lives)
	print("tata")
	if total_lives <= 0:
		game_over()
		return

func new_best_score():
	print ("lala")
	if total_points > best_score_save.best_score:
		best_score_save.best_score = total_points
		best_score_save.save()
	label_best_score.text = "Best Score: " + str(best_score_save.best_score)

func _ready() -> void:
	new_points()
	new_lives()
	menu_game_over.hide()

func _on_button_back_to_main_menu_pressed():
	get_tree().reload_current_scene()
	
func game_over():
	game_ended.emit()
	audio_stream_player_2d_2.stop()
	audio_stream_player_2d.play()
	menu_game_over.show()
	label_message.hide()
	#await get_tree().create_timer(2).timeout


func _on_button_difficulty_pressed() -> void:
	if get_tree().current_scene.scene_file_path == "res://Scenes/main.tscn":
		get_tree().change_scene_to_file("res://Scenes/main_2.tscn")
	else: get_tree().change_scene_to_file("res://Scenes/main.tscn")
