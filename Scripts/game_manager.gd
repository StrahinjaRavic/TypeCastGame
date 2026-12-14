extends Node2D

var chunk_scene = preload("res://Scenes/world.tscn")
var enemy = preload("uid://s3680an8ho1f")
@onready var wave: RichTextLabel = $"../Wave"
var wave_size = 5
@export var chunk_width: float = 352.0
@export var scroll_speed: float = 50.0
@export var chunks_buffer: int = 3

@onready var anim: AnimationPlayer = $"../AnimationPlayer"



var chunks: Array[Node2D] = []
var points = 0

func _ready() -> void:
	_spawn_enemy(500, -45)
	TypeManager.monster_killed.connect(func(): wave.add_point())
	start_wave(wave_size)
	var viewport_width = get_viewport_rect().size.x
	var chunks_needed = ceili(viewport_width / chunk_width) + chunks_buffer
	for i in chunks_needed:
		_spawn_chunk(i * chunk_width)

func _physics_process(delta: float) -> void:
	var move_amount = scroll_speed * delta
	for chunk in chunks:
		chunk.position.x -= move_amount

	if chunks.size() > 0:
		var oldest = chunks[0]
		if oldest.position.x + chunk_width < 0:
			oldest.queue_free()
			chunks.pop_front()
			_spawn_next_chunk()

func _spawn_chunk(x_pos: float) -> void:
	var chunk = chunk_scene.instantiate()
	chunk.position.x = x_pos
	add_child(chunk)
	chunks.append(chunk)

func _spawn_next_chunk() -> void:
	var last_chunk = chunks[chunks.size() - 1]
	_spawn_chunk(last_chunk.position.x + chunk_width)

func _spawn_enemy(x_pos: float, y_pos: float) -> void:
	var enemies = enemy.instantiate()
	enemies.position.x = x_pos
	enemies.position.y = y_pos
	add_child(enemies)
	pass
	
func add_point (value) -> void:
	points += value
func start_wave(n) -> void:
	wave.start_text(n)
	for i in range(n):
		_spawn_enemy(500, -15)
		await get_tree().create_timer(2).timeout
