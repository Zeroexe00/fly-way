extends AnimatedSprite2D


func _ready() -> void:
	animationLoop()


func animationLoop() -> void:
	play()
	await animation_finished
	play_backwards()
	await animation_finished
	animationLoop()
