extends Area2D

var again = true
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$AnimatedSprite2D.play("light")
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if $"../..".rest == 0 :
		if again:
			self.signaling()
			again = false
		
	
	pass


func signaling():
	if $signal/show.is_playing() or not $Timer.is_stopped(): return
	for i in get_overlapping_areas():
		if i.get_parent() and  i.get_parent().is_in_group("objet") and not i.get_parent().is_in_group("auto"):
			$signal/show.play("show")
			break

func hiding():
	$signal.visible = false

func _on_timer_timeout() -> void:
	again = true
	pass # Replace with function body.


func _on_show_animation_finished(anim_name: StringName) -> void:
	if $Timer.is_stopped(): $Timer.start(0.8)
	pass # Replace with function body.
