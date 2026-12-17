extends CharacterBody2D

var time:int = 0
var back:int 
var damage:bool = false
var crash:bool = false
var stop:bool = true
var move:bool = false
var step:Vector2 = Vector2(0,0)
var i:int = 0
var node:Node2D 
var collide:String = "" 
var except:String = ""
var fix:bool = false


func _ready() -> void:
	rotation_degrees = int(int(int(abs(rotation_degrees) +  45) / 90) * 90)* sign(rotation_degrees)
	node = $"../.."
	if is_in_group("iron") :  crash = true
	#if is_in_group("crusher") : $image.play("glitter")
	if is_in_group("factor") or is_in_group("power") : $image.play("light")
	if is_in_group("can be damage"): $image.frame = 0



func _process(delta: float) -> void:
	if not self.is_in_group("auto") : $image.global_rotation_degrees = 0
	if damage : 
		scale *= 1.05
		modulate.a -= 0.05
	
	
	if node.move and (not stop) and (not damage) and (not fix) :
		if not i and not self.is_in_group("auto"): 
			step = node.step
			for m in $point.get_overlapping_areas():
				if m.is_in_group("opposite") :
					step *= -1
		if i % 4 == 0 :
			if i : 
				collide = ""
				if time == 0 : except = ""
				in_motor()
				in_sponge() 
				if time : time -= 1
			stop = not obj_can_move(self)  
			#if is_in_group("red") : print(stop," ",not obj_can_move(self))
			
		if stop : 
			#if is_in_group("red") : print(name,"\nray 1 : ",$ray.can_i_move(self),"\nray 2 : ",$ray2.can_i_move(self),"\nray 3 : ",$ray3.can_i_move(self),"\n\n")
			collide = ""
			node.rest -= 1
			if i : $collide.play()
		else :
			if i % 4 == 0 : stop = in_stop()
			if not stop :
				node.one_move = true
				if (i == 0) and self.is_in_group("factor") : 
					var sqr = preload("res://sub scenes/square.tscn").instantiate()
					sqr.position = self.position
					#node.index += 1
					#sqr.name = "square_"+name+str(node.index)
					#node.hestory.insert( node.index - 1 , sqr)
					$"../../squares".add_child(sqr)
				position += step * 8
				i += 1
			else :
				collide = ""
				node.rest -= 1
				if i : $collide.play()
	pass
	
func obj_can_move(body: Node2D) -> bool :
	#if is_in_group("player") and name=="red" : print($ray.can_i_move(body)," ",$ray2.can_i_move(body)," ",$ray3.can_i_move(body)," ",$ray4.can_i_move(body))	
	#if is_in_group("red") : print($ray.can_i_move(body))
	return $ray.can_i_move(body) and $ray2.can_i_move(body) and $ray3.can_i_move(body) and $ray4.can_i_move(body)


func rotating() :
	for m in $point.get_overlapping_areas():
		if m.is_in_group("opposite") :
			rotation_degrees = new_angle(rotation_degrees)

func new_angle(n:int) -> int :
	n += 180
	if n > 210 or n == 270 or n == 360 :
		n -= 360
	return n


func in_motor() :
	for j in $point.get_overlapping_areas() :
		if j.is_in_group("motor"):
			rotation_degrees = j.rotation_degrees
			var dir:int = int(round(rotation_degrees))
			match dir:
				90 : step = Vector2(0,1)
				-90 : step = Vector2(0,-1)
				0 : step = Vector2(1,0)
				_ : step = Vector2(-1,0)
				
func collides() -> Array :
	return $point.get_overlapping_areas()
	#print(get_tree())

func in_stop() -> bool:
	for j in $point.get_overlapping_areas() :
		if j.is_in_group("stop"):
			if i : return true
	return false



func _on_point_body_entered(body: Node2D) -> void:
	if not damage and is_in_group("can be damage"):
		if (body.is_in_group("danger") and stop) or (body.is_in_group("crusher") and self.is_in_group("player")) :
			if not stop : node.rest -= 1
			if body.is_in_group("iron") : body.crash = false
			collision_layer = 0
			if is_in_group("green") : node.num_green -= 1
			if is_in_group("red") : node.num_red -= 1
			if is_in_group("blue") : node.num_blue -= 1
			$collide.stop()
			z_as_relative = false
			z_index = 100
			$crash.play()
			$point.monitorable =  false
			$point.monitoring =  false
			$image.play("crash")
			scale = Vector2(1,1)
			damage = true
			$Timer.start(0.4)
	pass # Replace with function body.

func in_sponge() :
	var b: bool = true
	var can:bool = false
	var obj:Node2D
	$ray.force_raycast_update()
	if $ray.is_colliding() :
		obj = $ray.get_collider() 
		var pop:bool = obj.is_in_group("sponge") and  self.is_in_group("sponge") 
		if (self.except != obj.name or obj.except != self.name or not pop) and obj.is_in_group("sponge") and back and (obj.in_stop() or obj.stop or collide_with_sponge(obj)) :
			b = false
			can = true
			
	if b :
		$ray2.force_raycast_update()
		if $ray2.is_colliding() :
			obj = $ray2.get_collider()
			if obj.is_in_group("sponge") and not $ray2.can_i_move(self) and obj.obj_can_move(obj) and not obj.stop and back :
				can = true
	if can :
		collide = obj.name
		back -= 1
		obj.shrink()
		rotation_degrees += 180
		$ray.force_raycast_update()
		if not $ray.is_colliding() :
			var dir:int = int(round(rotation_degrees))
			match dir:
				90,450 : 
					step = Vector2(0,1)
					rotation_degrees = 90
				-90,270 : 
					step = Vector2(0,-1)
					rotation_degrees = -90
				0,360 : 
					step = Vector2(1,0)
					rotation_degrees = 0
				_ : 
					step = Vector2(-1,0)
					rotation_degrees = 180
		else : rotation_degrees -= 180

func shrink() :
	if is_in_group("sponge") :
		$image/scaling.play("shriking")
		$collide.stop()
		$shrink.play()

func with_sponge() -> bool :
	$ray.force_raycast_update()
	if $ray.is_colliding() :
		var obj = $ray.get_collider() 
		if obj.is_in_group("sponge"): return true
	return false

func _on_timer_timeout() -> void:
	self.queue_free()
	pass # Replace with function body.
	
	
func collide_with_sponge(obj: Node2D) -> bool :
	for i in obj.collides() :
		if i.is_in_group("motor"):
			if obj.i > 3 : return not i.obj_can_move(i,obj) 
	var a = int(round(self.rotation_degrees))
	var b = int(round(obj.rotation_degrees))
	return not obj.obj_can_move(obj) or a != b
	
func is_in_sponge() -> bool :
	$ray.force_raycast_update()
	if $ray.is_colliding() :
		var obj = $ray.get_collider() 
		var pop:bool = obj.is_in_group("sponge") and  self.is_in_group("sponge") 
		if (self.except != obj.name or obj.except != self.name or not pop) and obj.is_in_group("sponge") and back and (collide_with_sponge(obj) or obj.in_stop() or obj.stop): return true
		
	$ray2.force_raycast_update()
	if $ray2.is_colliding() :
		var obj = $ray2.get_collider()
		if obj.is_in_group("sponge") and not $ray2.can_i_move(self) and obj.obj_can_move(obj) : return true
	return false


func crushing() :
	if not damage :
		if not stop : node.rest -= 1
		collision_layer = 0
		if is_in_group("green") : node.num_green -= 1
		if is_in_group("red") : node.num_red -= 1
		if is_in_group("blue") : node.num_blue -= 1
		$collide.stop()
		z_as_relative = false
		z_index = 100
		$crash.play()
		$point.monitorable =  false
		$point.monitoring =  false
		$image.play("crash")
		scale = Vector2(1,1)
		damage = true
		$Timer.start(0.4)


func its_mask() ->  int :
	return $ray.collision_mask


func _on_point_area_entered(area: Area2D) -> void:
	if not damage and is_in_group("player"):
		if area.is_in_group("electric")  :
			area.electrocute()
			modulate.v = 0.3
			if not stop : node.rest -= 1
			collision_layer = 0
			if is_in_group("green") : node.num_green -= 1
			if is_in_group("red") : node.num_red -= 1
			if is_in_group("blue") : node.num_blue -= 1
			$collide.stop()
			z_as_relative = false
			z_index = 100
			$crash.play()
			$point.monitorable =  false
			$point.monitoring =  false
			$image.play("crash")
			scale = Vector2(1,1)
			damage = true
			$Timer.start(0.4)
	pass # Replace with function body.
	
