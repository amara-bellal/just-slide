extends Area2D

var b:bool = true
var b2:bool = true
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$AnimatedSprite2D.play("fire")
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	#if (not $"../../firing".is_playing()) and b2: 
		#b2 = false
		#$Timer2.start(0.05)
	if b and false :
		b = false
		var point = preload("res://sub scenes/points.tscn").instantiate()
		add_child(point)
		$Timer.start()
	pass


func bomb() :
	var point = preload("res://sub scenes/bomb.tscn").instantiate()
	add_child(point)
	$fire.play()

func firing() :
	for i in get_overlapping_bodies():
		if i.is_in_group("can be damage") :
			i.modulate.v = 0.1
			i.crushing()
			bomb()

func _on_timer_timeout() -> void:
	b = true
	pass # Replace with function body.
