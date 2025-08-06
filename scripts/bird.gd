extends CharacterBody3D

@export var gravity: float = 9.8
@export var jump_speed: float = 5.0
@onready var animationTreeStateMachine = $AnimationTree.get("parameters/StateMachine/playback")
@onready var animationTree = $AnimationTree
@onready var audioStream = $AudioStreamPlayer
@onready var timer = $HitTimer

var positions: Array = [3, 0, -3]
var swipeLength: float = 100
var swiping: bool = false 
var startSwipe: Vector2 = Vector2(0,0)
var curSwipe: Vector2 = Vector2(0,0)
var threshold: float = 20
var swipeDir:int = 0
var curPos: int = 1

func _process(_delta: float) -> void:
	if Global.crounch:
		$AudioStreamPlayer2.play()
		Global.crounch = false
	if Global.hit:
		if Global.onceSound:
			$AudioStreamPlayer3.play()
			Global.onceSound = false
		$CollisionShape3D.disabled = true
	elif $CollisionShape3D.disabled:
		$CollisionShape3D.disabled = false
		
	if Input.is_action_just_pressed("sing"):
			audioStream.play()
			await audioStream.finished
	if Global.is_flaming:
		$Flames/GPUParticles3D.emitting = true
		$Flames2/GPUParticles3D.emitting = true
	else:
		$Flames/GPUParticles3D.emitting = false
		$Flames2/GPUParticles3D.emitting = false
		

func _physics_process(delta: float) -> void:
	velocity.y -= gravity * delta  # Apply gravity
	
	if is_on_floor():
		idle_walk_logic("Walk")
	else:
		idle_walk_logic("Idle")

	if Input.is_action_just_pressed("fly"):
		animationTree.set("parameters/FlapOneShot/request", AnimationNodeOneShot.ONE_SHOT_REQUEST_FIRE)
		velocity.y = jump_speed
	changeLine()
	if swipeDir == 1:
		if curPos < 2:
			curPos += 1
			position.x = positions[curPos]
			swipeDir = 0
	elif swipeDir == -1:
		if curPos > 0:
			curPos -= 1
			position.x = positions[curPos]
			swipeDir = 0
			
	move_and_slide()

func idle_walk_logic(stateName: String):
	animationTreeStateMachine.travel(stateName)

func changeLine():
	if Input.is_action_just_pressed("move_right"):
		swipeDir = 1
	if Input.is_action_just_pressed("move_left"):
		swipeDir = -1
		
	if Input.is_action_just_pressed("press"):
		if !swiping:
			swiping = true
			startSwipe = get_viewport().get_mouse_position()
	if Input.is_action_pressed("press"):
		if swiping:
			curSwipe = get_viewport().get_mouse_position()
			if startSwipe.distance_to(curSwipe) >= swipeLength:
				if startSwipe.x - curSwipe.x < 0:
					swipeDir = -1
				else:
					swipeDir = 1
				swiping = false
	else:
		swiping = false


func _on_hit_timer_timeout() -> void:
	Global.hit = false
