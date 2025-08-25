extends Area2D

func _physics_process(delta: float) -> void:
	if GameState.active: ## cheking if the game is active
		self.position.x -= GameState.pipe_speed ## moving backwards
		if self.position.x < -100: ## check if the pipe is off-screen
			self.position.x = 1400 ## moves pipe in front of viewpoint, to create illusion of endless pipes
			self.position.y = randi_range(-200, 200) # randomize vertical offset of pipe
	

func _on_body_entered(body: Node2D) -> void: ## this function has been connected to the body_entered signal of the Area2D, meaning it gets called everytime that signal is emitted
	if body.is_in_group("player"): ## check if the entering body is the player
		GameState.active = false ## stop game
