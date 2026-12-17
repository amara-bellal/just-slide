extends Sprite2D
var speed:Vector2 = Vector2.ZERO
const max = 0.5
const min = 10


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	scale *= randf_range(0.5,1)
	rotation_degrees = randf_range(0,360)
	while abs(speed.x) < (max/min) and abs(speed.y) < (max/min) :
		speed.x = randf_range(-1*max,max)
		speed.y = randf_range(-1*max,max)
	modulate.v = randf_range(0.2,1)
	if is_in_group("star point") : 
		modulate.v = randf_range(0.9,1)
	modulate.a = 1
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	position += speed
	modulate.a -= 0.02
	if modulate.a <= 0 : 
		queue_free()
	pass
