extends Node
var monsters: Dictionary = {}
var key = ""
var target = ""
var progress = ""
var current_target = null
var c = 0
var targetsplit: PackedStringArray = []
signal monster_killed

func add_to_dic(monster, word) -> void:
	monsters[monster] = word
	print(monsters)

func set_casting(value:bool):
	var player = get_tree().get_first_node_in_group("player")
	if player :
		player._cast(value)

func _input(event):
	if event is InputEventKey and event.pressed and not event.echo:
		key = event.as_text().to_lower()
		if current_target == null:
			for m in monsters:
				target = monsters.get(m)
				if target.begins_with(key):
					current_target = m
					print(monsters.get(current_target))
					c = 1
					break
		else:
			target = monsters.get(current_target)
			if c < target.length() and target[c] == key:
				if key == target[c]:
					c+=1
					print("true")
					set_casting(true)
					if c == target.length():
						print("Monster done")
						current_target.queue_free()
						monster_killed.emit()
						monsters.erase(current_target)
						current_target = null
						c = 0
						set_casting(false)
						
			else:
				print("false")
				set_casting(false)
				c = 0
				current_target._progress(target)
				current_target = null
		if(current_target != null):
			progress = "[color=green]"+target.substr(0, c) + "[/color]"+ target.substr(c)
			current_target._progress(progress)
				
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
