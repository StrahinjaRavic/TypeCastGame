extends Node2D

@onready var ray_cast_left: RayCast2D = $RayCastLeft
@onready var ray_cast_right: RayCast2D = $RayCastRight
@onready var label: RichTextLabel = $Label
@onready var anim: AnimationPlayer = $AnimationPlayer


const SPEED = 100
var word = ""
var words_file = FileAccess.open("res://Assets/google-10000-english-no-swears.txt", FileAccess.READ).get_as_text()
var words: PackedStringArray = words_file.split("\n")

var DIRECTION = -1

#Bio je test da za enemije sa istim pocetnim slovom
func _filter(words) -> PackedStringArray:
	var wordr : PackedStringArray
	for l in words:
		if l.begins_with("r"):
			wordr.append(l)
	return wordr

func _ready() -> void:
	words = _filter(words)
	word = Array(words).pick_random()
	anim.play("new_animation")
	label.set_text(word)
	TypeManager.add_to_dic(self, word)
	
func _progress(c) -> void:
	self.label.set_text(c)
	
func _process(delta: float) -> void:
	if ray_cast_right.is_colliding():
		DIRECTION = -1
	elif ray_cast_left.is_colliding(): 
		DIRECTION = 1
	
	
	position.x += DIRECTION * SPEED * delta


	
