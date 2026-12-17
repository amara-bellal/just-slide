extends RayCast2D





func can_i_move(body: Node2D) -> bool :
	self.force_raycast_update()
	if is_colliding() and not can_stop() : 
		var obj = get_collider()
		if obj.is_in_group("power") and obj.fix : return true
		if obj.is_in_group("objet") and not obj.stop :
			if (body.is_in_group("crusher") and obj.is_in_group("player")) or (obj.is_in_group("crusher") and body.is_in_group("player")): return true
			var a = int(round(obj.rotation_degrees))
			var b = (int(round(global_rotation_degrees))+270)%360-180
			for i in obj.collides() :
				if i.is_in_group("motor") :
					a = int(round(i.rotation_degrees))
					return ((abs(a-b) != 180)) or obj.i < 4
			#for i in obj.collides() :
				if i.is_in_group("stop") :
					return obj.i > 3 or (abs(a - b) != 180)
			return (abs(a - b) != 180) or not obj.obj_can_move(obj) or obj.stop
		return true
	return true
	pass

func can_stop() -> bool :
	$"../ray".force_raycast_update()
	return $"../ray".is_colliding()
