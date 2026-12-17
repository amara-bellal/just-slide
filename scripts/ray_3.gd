extends RayCast2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func can_i_move(body:Node2D) -> bool :
	#await get_tree().process_frame
	#print(body," :")
	self.force_raycast_update()
	if is_colliding() and not can_stop() :
		var obj = get_collider()
		if obj.is_in_group("power") and obj.fix : return true
		if obj.is_in_group("objet") and not obj.stop :
			var b1:bool = body.is_in_group("sponge") and not obj.is_in_group("sponge") 
			var b2:bool = obj.is_in_group("sponge") and not body.is_in_group("sponge") 
			if b2 : return true
			var b3:bool = obj.is_in_group("sponge") and  body.is_in_group("sponge") 
			if b3 :
				body.except = obj.name
				body.time = 1
			if (body.is_in_group("crusher") and obj.is_in_group("player")) or (obj.is_in_group("crusher") and body.is_in_group("player")): return true
			#print(obj.is_in_group("objet"),"   ",distance(obj,body),"  ",obj)
			var a = int(round(obj.rotation_degrees))
			var b = int(round(body.rotation_degrees))
			for i in obj.collides() :
				if i.is_in_group("motor") :
					#print(1)
					a = int(round(i.rotation_degrees))
					b = int(round(body.rotation_degrees))
					return ( a-b != 180 and not (abs(a-b) == 180 and b1) ) or obj.i < 4 or not obj.obj_can_move(obj) or obj.stop
				if i.is_in_group("stop") :
					#print(2)
					return obj.i > 3 or (a - b != 180 and not (abs(a-b) == 180 and b1))
			if a == b and obj.with_sponge() and obj.i>3 and obj.is_in_sponge() : 
				#print("yes i am here")
				a = new_angle(a)
				return (a-b != 180 and not (abs(a-b) == 180 and b1)) or not obj.obj_can_move(obj) or obj.stop
				
			#print(3," ",a," ",b," ",a-b)
			return (a-b != 180 and not (abs(a-b) == 180 and b1)) or not obj.obj_can_move(obj) or obj.stop 
	return true

func skip(body:Node2D) :
	body.except = ""
	body.time = 0

func new_angle(n:int) -> int :
	n += 180
	if n == 270 or n == 360 :
		n -= 360
	return n
	
func can_stop() -> bool :
	$"../ray".force_raycast_update()
	return $"../ray".is_colliding() 

func distance(x,y:Node2D) -> int :
	var l:int
	l = int(sqrt(pow(x.position.x - y.position.x,2) + pow(x.position.y - y.position.y,2)))
	return l
