extends Control

signal volume_change


@export var game: PackedScene = null

func _ready() -> void:
	$VBoxContainer/StartButton.text = tr("menu_btn_start")
	$VBoxContainer/GridContainer/VBoxContainer/MusicLabel.text = tr("music_volume")
	$VBoxContainer/GridContainer/VBoxContainer/SFXLabel.text = tr("effect_volume")
	$VBoxContainer/CreditButton.text = tr("btn_credits")
	$VBoxContainer/ExitButton.text = tr("btn_exit")
	$Label.text = tr("instruction")
	$VBoxContainer/VBoxContainer/Label.text = tr("lenguage")
	$Credits/VBoxContainer/Label.text = tr("btn_credits")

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
	$"../MenuAudioStreamPlayer".stop()
	$"../GameAudioStreamPlayer".play()
	var mainGameInstance = game.instantiate()
	add_sibling(mainGameInstance)

func _on_music_slider_value_changed(value):
	volume_change.emit(1, value)


func _on_sfx_slider_value_changed(value: float) -> void:
	volume_change.emit(2, value)


func _on_button_lenguage_ES_pressed() -> void:
	TranslationServer.set_locale("es")
	get_tree().reload_current_scene()


func _on_button_lenguage_EN_pressed() -> void:
	TranslationServer.set_locale("en")
	get_tree().reload_current_scene()
