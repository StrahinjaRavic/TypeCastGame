extends RichTextLabel
var goall = 0
var points = 0
@onready var game_manager: Node2D = %GameManager

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func start_text(goal) -> void:
	goall = goal
	points = 0
	set_text("0/" + str(goal))

func add_point() ->void:
	points+=1
	set_text(str(points) + "/" + str(goall))
	if points == goall:
		goall+=5
		game_manager.start_wave(goall)
		
