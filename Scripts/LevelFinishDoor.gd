extends Area2D

var is_locked = false

# Define the next scene to load in the inspector
@export var next_scene : PackedScene

func _process(delta):
	detect_lock()

# Load next level scene when player collide with level finish door.
func _on_body_entered(body):
	if body.is_in_group("Player") and !is_locked:
		get_tree().call_group("Player", "death_tween") # death_tween is called here just to give the feeling of player entering the door.
		AudioManager.level_complete_sfx.play()
		SceneTransition.load_scene(next_scene)

func detect_lock():
	if $CollisionShape2D.is_colliding():
		is_locked = true
	else:
		is_locked = false
