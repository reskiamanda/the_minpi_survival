extends Node

signal level_completed

var coins_collected: int = 0
var coins_required: int = 0

var unlocked_level: int = 1

var hud: CanvasLayer = null


func reset_for_level(required_coins: int) -> void:
	coins_collected = 0
	coins_required = required_coins

	if hud != null:
		hud.update_coins(coins_collected, coins_required)


func add_coin() -> void:
	coins_collected += 1

	if hud != null:
		hud.update_coins(coins_collected, coins_required)

	if coins_required > 0 and coins_collected >= coins_required:
		print("Level Complete! Semua coin sudah dikumpulkan.")
		emit_signal("level_completed")


func unlock_level(level_num: int) -> void:
	if level_num > unlocked_level:
		unlocked_level = level_num

		var cfg := ConfigFile.new()
		cfg.load("user://save.cfg")
		
		cfg.set_value("progress", "unlocked_level", unlocked_level)
		cfg.save("user://save.cfg")

		print("Level", level_num, "unlocked.")


func load_progress() -> void:
	var cfg := ConfigFile.new()
	var err := cfg.load("user://save.cfg")

	if err == OK:
		unlocked_level = int(cfg.get_value("progress", "unlocked_level", 1))
	else:
		unlocked_level = 1

	print("Unlocked level:", unlocked_level)
