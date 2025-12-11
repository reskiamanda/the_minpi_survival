extends CanvasLayer

signal next_level_pressed

@onready var coins_label: Label = $CoinsLabel
@onready var popup: Control = $LevelCompletePopup
@onready var next_btn: Button = $LevelCompletePopup/NextLevelButton
@onready var retry_btn: Button = $LevelCompletePopup/RetryButton

func _ready() -> void:
	popup.visible = false
	
	if not next_btn.pressed.is_connected(_on_next_pressed):
		next_btn.pressed.connect(_on_next_pressed)
		
	if not retry_btn.pressed.is_connected(_on_retry_pressed):
		retry_btn.pressed.connect(_on_retry_pressed)


func update_coins(collected: int, required: int) -> void:
	coins_label.text = "Coins: %d / %d" % [collected, required]


func show_level_complete() -> void:
	popup.visible = true


func hide_level_complete() -> void:
	popup.visible = false


func _on_next_pressed():
	next_level_pressed.emit()

func _on_retry_pressed():
	get_tree().reload_current_scene()
