extends Control

signal volume_change
signal game_start


func _on_exit_button_pressed() -> void:
	get_tree().quit()


func _on_credit_button_pressed() -> void:
	$AnimatedSprite2D.hide()
	$Label.hide()
	$Credits.show()


func _on_close_credits_pressed() -> void:
	$AnimatedSprite2D.show()
	$Label.show()
	$Credits.hide()


func _on_start_button_pressed() -> void:
	hide()
	$"../AudioManager/MenuAudioStreamPlayer".stop()
	$"../AudioManager/GameAudioStreamPlayer".play()
	game_start.emit()

func _on_music_slider_value_changed(value):
	volume_change.emit(1, value)


func _on_sfx_slider_value_changed(value: float) -> void:
	volume_change.emit(2, value)


func _on_button_lenguage_ES_pressed() -> void:
	TranslationServer.set_locale("es")


func _on_button_lenguage_EN_pressed() -> void:
	TranslationServer.set_locale("en")
