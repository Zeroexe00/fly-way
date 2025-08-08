extends Node3D


@onready var asp = $MenuAudioStreamPlayer
@onready var gameAsp = $GameAudioStreamPlayer
@onready var mainMenu = $"../MainMenu"
@onready var mainMenuMusicSlider = $"../MainMenu/VBoxContainer/GridContainer/VBoxContainer/MusicSlider"
@onready var mainMenuSFXSlider = $"../MainMenu/VBoxContainer/GridContainer/VBoxContainer/SFXSlider"

var user_prefs: UserPreferences


func _ready() -> void:
	user_prefs = UserPreferences.load_or_create()
	mainMenuMusicSlider.value = user_prefs.music_audio_level
	mainMenuSFXSlider.value = user_prefs.sfx_audio_level
	AudioServer.set_bus_volume_db(0, linear_to_db(user_prefs.music_audio_level))
	AudioServer.set_bus_volume_db(1, linear_to_db(user_prefs.sfx_audio_level))
	asp.play()
	var musicSlidersNodes = get_tree().get_nodes_in_group("musicSlider")
	var sfxSlidersNodes = get_tree().get_nodes_in_group("sfxSlider")
	for mSlider in musicSlidersNodes:
		mainMenuMusicSlider.share(mSlider)
	for sfxSlider in sfxSlidersNodes:
		mainMenuSFXSlider.share(sfxSlider)
	
	
func _on_change_volumen(busIndex, value) -> void:
	AudioServer.set_bus_volume_db(busIndex, linear_to_db(value))
	AudioServer.set_bus_mute(busIndex, value < 0.04)
	if user_prefs and busIndex == 1:
		user_prefs.music_audio_level = value
		user_prefs.save()
	if user_prefs and busIndex == 2:
		user_prefs.sfx_audio_level = value
		user_prefs.save()
	
