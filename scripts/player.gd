## the keyword "extends", followed by a node type, 
## is used to tell the script what type of node its going to be attached to, 
## and therefore what methods/parameters/signals... it should inherit
extends CharacterBody2D

const jump_strength: int = -250 ## constant (never changing) variable for the strength of a player jump
const gravity: int = 10 ## constant for the players gravity

@export var active = true ## gets disabled on player death; export keyword used to make variable accesible to other scripts

func _physics_process(delta: float) -> void: ## _physics_process gets called every physics frame
	if Input.is_action_just_pressed("ui_up") and active: ## checking if the jump input has just been pressed and player is still alive
		velocity.y = jump_strength # setting vertical speed to jumpsstrength to make the player go up when jumping
	
	velocity.y += gravity ## adding gravity every frame, to create downward force and momentum
	
	move_and_slide() ## function telling CharacterBody2D to move according to its velocity
	active = GameState.active ## GameState is a global script used for storing the games state
