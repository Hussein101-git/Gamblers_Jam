extends CharacterBody2D
var collect = 0

const SPEED = 200
const JUMP_VELOCITY = -300

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	# Handle jump.
	if Input.is_action_just_pressed("Jump") and is_on_floor() and collect != 1:
		velocity.y = JUMP_VELOCITY
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("Left", "Right")
	if direction:
		if(collect != 1):
			velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	move_and_slide()
@onready var timer: Timer = $Timer
func _on_area_2d_body_entered(_body: Node2D) -> void:
	if(collect != 1):
		$AudioStreamPlayer2D.play()
		timer.start(2.5) #10.5
		collect = 1
@onready var tutorial_text_6: Label = %"Tutorial text 6"

func _on_timer_timeout() -> void:
	tutorial_text_6.text = "..."
	$Timer2.start(4)


func _on_timer_2_timeout() -> void:
	tutorial_text_6.text = "you hear that?"
	$Timer3.start(4)

func _on_timer_3_timeout() -> void:
	get_tree().change_scene_to_file("res://Lvl 2.tscn")
	queue_free()
