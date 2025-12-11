extends Control

var main_scene := preload("res://assets/scenes/main.tscn")

func _ready():
	$CanvasLayer/Narasi1.modulate.a = 0
	$CanvasLayer/Narasi2.modulate.a = 0
	$CanvasLayer/Narasi3.modulate.a = 0
	$CanvasLayer/Narasi4.modulate.a = 0
	$CanvasLayer/StartButton.modulate.a = 0
	$CanvasLayer/ExitButton.modulate.a = 0
	
	$AnimationPlayer.play("intro_sequence")


func _on_StartButton_pressed():
	$AnimationPlayer.play("fade_out")
	await $AnimationPlayer.animation_finished

	get_tree().change_scene_to_packed(main_scene)


func _on_ExitButton_pressed():
	get_tree().quit()
