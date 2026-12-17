extends StaticBody2D

var n:int = 3
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Sprite2D/AnimationPlayer.play("zoom")
	pass # Replace with function body.

func _process(delta: float) -> void:
	if is_in_group("timer square"): 
		$Sprite2D/timer.frame = 3 - n

func remove():
	collision_layer = 0
	$CollisionShape2D.disabled = true
	$Sprite2D/AnimationPlayer.play("leave")




func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name == "leave" :
		queue_free()
	pass # Replace with function body.
