extends Node3D

@export var modules: Array[PackedScene] = []
@export var items: Array[PackedScene] = []

var amount : int = 40
var rng : RandomNumberGenerator = RandomNumberGenerator.new()
var offset : float = 10.0

var initObj = 0
var positions= [3, 0, -3]


func _ready() -> void:
	for n in amount:
		spawnModule(n * offset)


func spawnModule(n: float) -> void:
	if initObj > 5:
		rng.randomize()
		var num = rng.randi_range(0, modules.size() - 1)
		var instance = modules[num].instantiate()
		instance.position.z = n
		add_child(instance)
		var itemInstance = items[0].instantiate()
		itemInstance.rotation.y = deg_to_rad(90.0)
		itemInstance.position.z = n
		itemInstance.position.x = positions[randi_range(0,2)]
		itemInstance.position.y = 1.0
		add_child(itemInstance)
	else:
		var instance = modules[0].instantiate()
		instance.position.z = n
		add_child(instance)
		initObj += 1
