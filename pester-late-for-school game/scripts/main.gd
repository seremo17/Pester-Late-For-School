extends Node2D

var score: int = 0
@onready var score_label = $HUD/ScorePanel/ScoreLabel

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	_setup_level()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func _setup_level() -> void: 
		# Connect Redbull
	var Redbull = $LevelRoot.get_node_or_null("RedBull")
	if Redbull:
		for enemy in Redbull.get_children():
			enemy.collected.connect(increase_score) 
	
	
	# Connect enemies
	var Ivise = $LevelRoot.get_node_or_null("Ivise")
	if Ivise:
		for enemy in Ivise.get_children():
			enemy.player_died.connect(_on_player_died)

# ------------------------
# SIGNAL HANDLERS
# ------------------------

func _on_player_died(body):
	print("Player killed")
	body.die()  

# ------------------------
# SCORE 
# ------------------------

func increase_score() -> void:
	score += 1
	score_label.text = "SCORE: %s" % score
