extends CharacterBody2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var timer: Timer = $Timer
const SPEED = 0
const JUMP_VELOCITY = -500.0
const DASH_SPEED = 500.0
const DASH_DURATION = 0.15   # how long the dash lasts
const DASH_COOLDOWN = 0.5    # how long before you can dash again

var can_dash = true
var is_dashing = false
var dash_time_left = 0.0
var last_dir = 1

func _ready():
	add_to_group("player")
	animated_sprite_2d.play("Idle")

func _cast(is_casting):
	if is_casting == false:
		animated_sprite_2d.play("Idle")
	else:
		animated_sprite_2d.play("Casting")

#func dash(dir: float) -> void:
	#if can_dash:
		#is_dashing = true
		#can_dash = false
		#dash_time_left = DASH_DURATION
		#timer.start(DASH_COOLDOWN)

#func _physics_process(delta: float) -> void:
	## Add the gravity.
	#if not is_on_floor():
		#velocity += get_gravity() * delta
#
	## Handle jump.
	#if Input.is_action_just_pressed("jump") and is_on_floor():
		#velocity.y = JUMP_VELOCITY
#
	#var direction = 1
	#if direction == 1:
		#animated_sprite_2d.flip_h = false
		#last_dir = 1
	#elif direction == -1:
		#animated_sprite_2d.flip_h = true
		#last_dir = -1
#
	#if is_on_floor():
		#if is_dashing:
			#animated_sprite_2d.play("Roll")
		#elif direction == 0:
			#animated_sprite_2d.play("Idle")
		#else:
			#animated_sprite_2d.play("Run")
	#else:
		#animated_sprite_2d.play("Jump")
#
	## Dash state handling — this is what makes it last more than one frame
	#if is_dashing:
		#dash_time_left -= delta
		#if dash_time_left <= 0.0:
			#is_dashing = false
	#else:
		#if direction:
			#velocity.x = direction * SPEED
		#else:
			#velocity.x = move_toward(velocity.x, 0, SPEED)
#
	#if Input.is_action_just_pressed("dash"):
		#animated_sprite_2d.play("Roll")
		#dash(last_dir)
	#
#
	#move_and_slide()

func _on_timer_timeout() -> void:
	can_dash = true
