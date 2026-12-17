extends Area2D

var posy:float
const p = 0.001
var touch:bool = false
var reload = true
var collect:bool = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$PointLight2D.visible = true
	$image.self_modulate.v = 0.8
	$light.play("light")
	posy = $image.global_position.y
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	$PointLight2D.global_position = $image.global_position
	if not touch :
		var n:float = Time.get_ticks_msec()
		$image.global_position.y = 5 * sin(n*p) + posy
		$image.global_rotation_degrees = 10 * sin(1 + n*p)
		$image.scale.x = 1 + 0.07 * cos(n*p)
		$image.scale.y = $image.scale.x
		touch = is_taking()
		if reload and false :
			var point = load("res://sub scenes/point_star.tscn").instantiate()
			$image.add_child(point)
			point.position = Vector2.ZERO
			reload = false
			$Timer.start(0.2)
	else :
		modulate.a -= 0.05
		scale *= 1.01
		position.y -= 0.3
		$"image/CPUParticles2D".emitting = false
		if modulate.a <= 0 : queue_free()
		
	pass
	
func is_taking() -> bool :
	for i in get_overlapping_bodies():
		if i.is_in_group("player") :
			collect = true
			$PointLight2D.visible = false
			return true
	return false


func _on_timer_timeout() -> void:
	reload = true
	pass # Replace with function body.
