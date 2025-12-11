extends Node

@export var coin_scene: PackedScene
@export var spawn_on_ready: bool = true

func _ready() -> void:
	if spawn_on_ready:
		spawn_coins()

func spawn_coins() -> void:
	if coin_scene == null:
		push_error("CoinSpawner: coin_scene belum ditentukan!")
		return
	for child in get_children():
		if child is Marker2D:
			var coin = coin_scene.instantiate()
			
			if coin is Node2D:
				coin.global_position = child.global_position
			add_child(coin)
