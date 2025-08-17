extends Node3D


@export var gameOverScene: PackedScene = null
@export var game: PackedScene = null
@onready var gameMusicPlayer = $"../AudioManager/GameAudioStreamPlayer"
@onready var gameSceneInstance = null
@onready var gameOverInstance = null

func _on_game_start() -> void:
	var gameInstance = game.instantiate()
	gameInstance.connect("die", _on_game_over)
	if not gameOverInstance == null:
		gameOverInstance.queue_free()
	add_child(gameInstance)
	gameSceneInstance = gameInstance

func _on_game_over() -> void:
	gameMusicPlayer.stop()
	gameOverInstance = gameOverScene.instantiate()
	gameOverInstance.connect("restart",_on_restart_game)
	add_child(gameOverInstance)
	gameSceneInstance.queue_free()
	

func _on_restart_game()-> void:
	_on_game_start()
