extends Node3D


@export var gameOverScene: PackedScene = null
@export var game: PackedScene = null

func _on_game_start() -> void:
	var gameInstance = game.instantiate()
	gameInstance.connect("die", _on_game_over)
	add_child(gameInstance)
	

func _on_game_over() -> void:
	var gameOverInstance = gameOverScene.instantiate()
	add_child(gameOverInstance)
