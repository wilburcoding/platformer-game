extends Node2D

var score = 0
var spawn_position: Vector2

func _ready():
	spawn_position = $Player.position
	print(spawn_position)

	for coin in get_tree().get_nodes_in_group("coins"):
		coin.collected.connect(_on_coin_collected)
		print("Coin pls connected")

func _on_coin_collected():
	print("score go up uppy")
	score += 1
	$CanvasLayer/Label.text = "Coins: %d" % score
