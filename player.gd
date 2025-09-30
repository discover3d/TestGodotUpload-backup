extends Area2D

#coded using examples from Godot Docs, citing github
#Title: 03.coding_the_player.rst
#Author:  et al. 
#published: March 4 2021
#permalink: https://github.com/godotengine/godot-docs/blob/3521a55f5158f58850cbc9688dbe5fcf0f9c03c6/getting_started/first_2d_game/03.coding_the_player.rst
#publisher: Github
#commit hash: e3986bf71e3d8d57af77d800fa3fe8bab8263033

@export var speed = 200

func _process(delta):
	var velocity = Vector2.ZERO
	if Input.is_action_pressed("move_left"):
		velocity.x += -1
	if Input.is_action_pressed("move_right"):
		velocity.x += 1
	if Input.is_action_pressed("move_up"):
		velocity.y += -1
	if Input.is_action_pressed("move_down"):
		velocity.y += 1
		
	if velocity.length() > 0:
		velocity = velocity.normalized() * speed
		
	position += velocity * delta
	print(position)
	
	
