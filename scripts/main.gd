extends Node2D

@export var level_id: int = 1
@export var coins_required: int = 5

@onready var hud_node: CanvasLayer = $HUD 

var on_level_completed_callable: Callable
var on_next_level_pressed_callable: Callable


func _ready():
	on_level_completed_callable = Callable(self, "_on_level_completed")
	on_next_level_pressed_callable = Callable(self, "_on_next_level_button_pressed")
	
	GameManager.hud = hud_node
	GameManager.reset_for_level(coins_required)

	if GameManager.is_connected("level_completed", on_level_completed_callable):
		GameManager.disconnect("level_completed", on_level_completed_callable)
	GameManager.connect("level_completed", on_level_completed_callable)

	if hud_node is CanvasLayer: 
		if hud_node.is_connected("next_level_pressed", on_next_level_pressed_callable):
			hud_node.disconnect("next_level_pressed", on_next_level_pressed_callable)
		hud_node.connect("next_level_pressed", on_next_level_pressed_callable)
	
	hud_node.hide_level_complete()


func _on_level_completed() -> void:
	print("Level Complete Diterima! Menampilkan HUD...")
	$HUD.show_level_complete()
	GameManager.unlock_level(level_id + 1)


func _on_next_level_button_pressed():
	var next_level_id = level_id + 1
	var next_level_path: String
	var base_path = "res://assets/scenes/"
	
	print("Mencoba pindah dari Level ID:", level_id, " ke ID:", next_level_id)
	
	if next_level_id == 1:
		next_level_path = base_path + "main.tscn"
	else:
		next_level_path = base_path + "main" + str(next_level_id) + ".tscn"
	
	
	if FileAccess.file_exists(next_level_path):
		print("Ditemukan! Pindah ke level:", next_level_path)
		get_tree().change_scene_to_file(next_level_path)
	else:
		print("Selamat! Semua Level telah diselesaikan atau level berikutnya tidak ditemukan.")
		get_tree().change_scene_to_file(base_path + "main.tscn")
