extends Area2D

@export var collect_sound: AudioStream

func _ready() -> void:

	if $CoinSprite:
		$CoinSprite.play("spin")


func _on_body_entered(body: Node) -> void:
	if body.name == "Player" or body.get_class() == "CharacterBody2D":
		GameManager.add_coin()
	
		if collect_sound:
			var p = AudioStreamPlayer2D.new()
			p.stream = collect_sound
			add_child(p)
			p.play()
		queue_free()
