extends RayCast2D





func can_i_move(body: Node2D) -> bool :
	self.force_raycast_update()
	if is_colliding() : 
		var obj = get_collider()
		if obj.is_in_group("power") and obj.fix : return false
		if obj.is_in_group("factor") : return false
		var b3:bool = obj.is_in_group("sponge") and  body.is_in_group("sponge") 
		if b3 :
			body.except = obj.name
			#print(body.except," ",obj.except)
			
			
		if (body.is_in_group("crusher") and obj.is_in_group("player")) or (obj.is_in_group("crusher") and body.is_in_group("player")): return true
		if obj.is_in_group("objet") and ( (not body.is_in_group("sponge")) or body.name != obj.collide):
			#if body.is_in_group("red") : print(is_in_rot(obj,body)," ",(body.is_in_group("iron") and body.i>3 and obj.is_in_group("can be damage") and body.crash and can_move(obj,body)))
			var b1:bool = is_in_rot(obj,body)
			var b2:bool = body.is_in_group("iron") and body.i>3 and obj.is_in_group("can be damage") and body.crash and can_move(obj,body)
			#print(b1,"  ",b2," ",b1 or b2)
			return b1 or b2
		#if body.is_in_group("red"): print("what ?")
		if body.i and obj.is_in_group("rock") : 
			obj.touching()
		return false
	else : 
		#if body.is_in_group("motor") : print(body,"  ahh yes i am seul")
		return true
	pass

func is_in_rot(obj,body:Node2D) -> bool :
	#if body.is_in_group("red") : print(body,"    ",obj)
	for i in obj.collides() :
		if i.is_in_group("motor") :
			var a = int(round(i.rotation_degrees))
			var b = int(round(body.rotation_degrees))
			#if body.is_in_group("red") : print(a," ",b," ",a-b," ",obj.i)
			#print(body," ",(abs(a-b) != 180) and i.obj_can_move(i,obj) and obj.i > 3)
			#print(body," ",(obj.i < 4) and obj.obj_can_move(obj) and not obj.stop)
			
			return (((abs(a-b) != 180) and i.obj_can_move(i,obj) and obj.i > 3) or ((obj.i < 4) and obj.obj_can_move(obj) and not obj.stop))
		if i.is_in_group("stop") :
			return obj.i < 4 and obj.obj_can_move(obj)  and not obj.stop
	return (int(round(obj.rotation_degrees)) == int(round(body.rotation_degrees))) and obj.obj_can_move(obj)  and not obj.stop


func can_move(obj,body:Node2D) -> bool :
	var can:bool = false
	var ok:bool = true
	for i in obj.collides() :
		if i.is_in_group("motor") :
			var a = int(round(i.rotation_degrees))
			var b = int(round(body.rotation_degrees))
			#if body.is_in_group("red") : print(a," ",b," ",a-b)
			ok = false
			if not ((i.obj_can_move(i,obj) and obj.i > 3) or (obj.i < 4 and ( obj.obj_can_move(obj) and not obj.stop))) : 
				can = true
			
		if i.is_in_group("stop") :
			if obj.i > 3 : 
				ok = false
				can = true
	
	if not obj.obj_can_move(obj) and ok : can = true
	if can :
		var dir = obj.rotation_degrees
		obj.rotation_degrees = body.rotation_degrees
		var b:bool = not obj.obj_can_move(obj)
		obj.rotation_degrees = dir
		return b
	else : return false
	
	
# (obj.rotation_degrees == body.rotation_degrees) or
