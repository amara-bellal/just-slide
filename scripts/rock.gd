extends StaticBody2D

var touch = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$image.frame = 0
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if $image.frame == 17 : queue_free()
	pass


func touching():
	touch = true
	if not $image/spake.is_playing() : $image/spake.play("damage")

func spake():
	if touch :
		$rock.play()
		$CollisionShape2D.disabled = true
		$image/spake.pause()
		$image.position.x = 0
		$image.play("spake")
