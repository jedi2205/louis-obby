extends Area2D

@onready var timer = $Timer
@onready var audio_player = $AudioStreamPlayer

func _on_body_entered(body):
	print("You died!")
	audio_player.play()
	Engine.time_scale = 0.5
	body.get_node("CollisionShape2D").queue_free()
	timer.start()


func _on_timer_timeout():
	Engine.time_scale = 1
	get_tree().reload_current_scene()
