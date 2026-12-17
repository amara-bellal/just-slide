extends Area2D

var lvl:Node2D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$PointLight2D.visible = true
	$color.frame = 0
	$color.play("color")
	$light.play("light")
	lvl = $"../.."
	pass # Replace with function body.


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("green") and is_in_group("green flag"):
		lvl.rest_green += 1
	if body.is_in_group("red") and is_in_group("red flag"):
		lvl.rest_red += 1
	if body.is_in_group("blue") and is_in_group("blue flag"):
		lvl.rest_blue += 1
	pass # Replace with function body.


func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("green") and is_in_group("green flag") :
		lvl.rest_green -= 1
	if body.is_in_group("red") and is_in_group("red flag"):
		lvl.rest_red -= 1
	if body.is_in_group("blue") and is_in_group("blue flag"):
		lvl.rest_blue -= 1
	pass # Replace with function body.
