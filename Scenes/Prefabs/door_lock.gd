extends Area2D

# --------- Variables --------- #

@export var Door_Color = "Blue"



@onready var Door_sprite = $AnimatedSprite2D

# --------- BUILT-IN FUNCTIONS --------- #

func _ready():
	handle_color()

func _process(delta):
	pass

# --------- CUSTOM FUNCTIONS --------- #

func handle_color():
	if Door_Color == "Blue":
		Door_sprite.play("Blue_Door")
	elif Door_Color == "Yellow":
		Door_sprite.play("Yellow_Door")
	elif Door_Color == "Red":
		Door_sprite.play("Red_Door")
	elif Door_Color == "Green":
		Door_sprite.play("Green_Door")
