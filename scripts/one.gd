extends Area2D

var num:int = 0
var add:bool = false
var stop = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$light.play("light")
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not stop:
		if num : add = true
		if add and num == 0 :  
			stop = true
			var sqr = preload("res://sub scenes/square2.tscn").instantiate()
			sqr.position = position
			$"../../squares".add_child(sqr)
			
	pass


func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("objet"): 
		$CollisionShape2D.position = body.step * (-8)
		num += 1
	pass # Replace with function body.


func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("objet"): num -= 1
	pass # Replace with function body.
