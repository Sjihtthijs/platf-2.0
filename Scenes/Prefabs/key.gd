extends Area2D

@export var Key_Color = "Blue"
var Picked_Up = false

@onready var Key_sprite = $AnimatedSprite2D

func _ready():
	handle_color()

func _process(delta):
	detect_player()
	if Picked_Up:
		remove_lock()

func handle_color():
	if Key_Color == "Blue":
		Key_sprite.play("Blue_Key")
	elif Key_Color == "Yellow":
		Key_sprite.play("Yellow_Key")
	elif Key_Color == "Red":
		Key_sprite.play("Red_Key")
	elif Key_Color == "Green":
		Key_sprite.play("Green_Key")

func detect_player():
	if $CollisionShape2D.is_colliding():
		Picked_Up = true

func remove_lock():
	connect()
