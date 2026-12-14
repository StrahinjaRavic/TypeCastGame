extends Area2D

@onready var timer: Timer = $Timer

func _on_body_entered(body: Node2D) -> void:
	print("Hit")
	Engine.time_scale = 0.5
	TypeManager.monsters.clear()
	body.get_node("CollisionShape2D").queue_free()
	timer.start()


func _on_timer_timeout() -> void:
	Engine.time_scale = 1
	#VariableReset.reset()
	
	get_tree().reload_current_scene()
	
