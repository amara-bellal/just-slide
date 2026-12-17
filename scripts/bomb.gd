extends Sprite2D



const ratio = 0.3

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	position = Vector2.ZERO
	scale = Vector2(ratio,ratio)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	scale *= 1.07
	modulate.a -= 0.03
	if modulate.a <= 0 : queue_free()
	pass
