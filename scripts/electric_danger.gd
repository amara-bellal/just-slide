extends Area2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$AnimatedSprite2D.play("electric")
	
	pass # Replace with function body.

func _process(delta: float) -> void:
	#if not $"../../ecltricity".is_playing():
		#$"../../ecltricity".play()
	pass

func electrocute() :
	$electrocute.play()
# Called every frame. 'delta' is the elapsed time since the previous frame.
