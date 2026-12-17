extends RayCast2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	collide_with_areas = true
	collide_with_bodies = false
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func can_i_move(body : Node2D) -> bool :
	force_raycast_update()
	if is_colliding() :
		var i = get_collider()
		if i.is_in_group("ray") :
			var a = int(round(i.rotation_degrees))
			var b = int(round(body.rotation_degrees))
			return abs(a - b) != 180
	return true
