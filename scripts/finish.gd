extends Sprite2D

var i:int = 40
var j:int = 50
var b:bool = true
var v:bool = false
var speed = 30
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if b :
		if i :
			position.x += speed * 3
			speed -= 0.75
			i -= 1
		else :
			speed = 10
			b = false 
			$Timer.start(0.8)
	else:
		if v :
			if j :
				position.x += speed * 3
				speed += 0.75
				j -= 1
			else : self.queue_free()
	pass


func _on_timer_timeout() -> void:
	v = true
	pass # Replace with function body.
