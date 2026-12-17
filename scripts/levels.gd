extends Node2D


@export var number_of_moves:int

const back = 3

var current_moves :int = 0
var rep:int = 3
var x = -1000
var win:bool = false
var b:bool = true
var stop:bool = true
var move:bool = false
var i:int = 0 
var rest:int = 0
var new_move:bool = true
var dir:int
var step:Vector2 = Vector2(0,0)
var num_box:int = 0
var num_player:int = 0
var num_flag:int = 0
var num_motor:int = 0
var num_green_flag:int = 0
var num_red_flag:int = 0
var num_blue_flag:int = 0
var num_iron:int = 0
var num_stop:int = 0
var num_green:int = 0
var num_red:int = 0
var num_blue:int = 0
var rest_green:int = 0
var rest_red:int = 0
var rest_blue:int = 0
var index:int = 0
const max = 3
var hestory : Array = []
var one_move:bool = false
var added:bool = false
var star:int = 0
var num_stars:int = 0
var all_stars:int
var unlock:bool = false
var failed : bool = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	if $wires :
		for i in $wires.get_children():
			i.modulate.a = 0.35
	
	$"../..".mission1 = false
	$"../..".mission2 = false
	$"../..".mission3 = false
	
	rest = 0
	new_move = true
	
	for u in $player.get_children():
		num_player += 1
		if u.is_in_group("green") : num_green += 1
		if u.is_in_group("red") : num_red += 1
		if u.is_in_group("blue") : num_blue += 1
	
	#for u in $boxes.get_children():
		#num_box += 1
	
	for u in $flags.get_children():
		if u.is_in_group("green flag") : num_green_flag += 1
		if u.is_in_group("red flag") : num_red_flag += 1
		if u.is_in_group("blue flag") : num_blue_flag += 1
	
	all_stars = $star.get_child_count()
	$"../..".all_stars = all_stars
	pass # Replace with function body.

func _process(delta: float) -> void:
	
	if $fires.get_child_count() > 0 and not $firing.is_playing(): $firing.play()
	if $"electric danger".get_child_count() > 0 and not $ecltricity.is_playing(): $ecltricity.play() 
	failed = (num_green < num_green_flag) or (num_red < num_red_flag) or (num_blue < num_blue_flag) 
	
	$"../..".mission2 = current_moves <= number_of_moves
	stars_collected()
	$"../..".num_stars = num_stars
	$"../..".mission3 = num_stars == all_stars
	$"../..".mission1 = win
	if win : $"../..".star()
	
	if not win and not $"../..".pause and not $"../..".move and not unlock:
		
		if one_move and not added :
			current_moves += 1
			added = true
			
			
		if stop and  new_move  :
			move = false
			if Input.is_action_just_pressed("up") :
				dir = -90
				step = Vector2(0,-1)
				move = true
			else: 
				if Input.is_action_just_pressed("left") :
					dir = 180
					step = Vector2(-1,0)
					move = true
				else: 
					if Input.is_action_just_pressed("right") :
						dir = 0
						step = Vector2(1,0)
						move = true
					else: 
						if Input.is_action_just_pressed("down") :
							dir = 90
							step = Vector2(0,1)
							move = true
			b = move
			move = false
			
			
			
			
			if b :
				one_move = false
				added = false
				rest = 0
				for u in $player.get_children():
					u.rotation_degrees = dir
					u.rotating()
					u.i = 0
					u.stop = false
					u.back = back
					if not u.damage : rest += 1
				
				for j in $boxes.get_children():
					j.rotation_degrees = dir
					j.rotating()
					j.i = 0
					j.stop = false
					j.back = back
					if not j.damage : rest += 1
				
				if $"auto" :
					for j in $"auto".get_children():
						j.i = 0
						j.step = set_steps(j.rotation_degrees)
						j.stop = false
						j.back = back
						rest += 1
					
				for j in $factors.get_children():
					j.rotation_degrees = dir
					j.rotating()
					j.i = 0
					j.stop = false
					j.back = back
					rest += 1
					
				for j in $generators.get_children():
					if not j.fix :
						j.rotation_degrees = dir
						j.rotating()
						j.i = 0
						j.stop = false
						j.back = back
						rest += 1
				
				for j in $irons.get_children():
					j.rotation_degrees = dir
					j.rotating()
					j.i = 0
					j.stop = false
					j.back = back
					j.crash = true
					rest += 1
				
				for j in $crusher.get_children():
					j.rotation_degrees = dir
					j.rotating()
					j.i = 0
					j.stop = false
					j.back = back
					rest += 1
				
				for j in $sponges.get_children():
					j.rotation_degrees = dir
					j.rotating()
					j.i = 0
					j.stop = false
					j.back = back
					j.time = 0
					j.except = ""
					rest += 1
					
				
					
				stop = false
			move = b
		
		
		if rest : 
			if new_move :
				new_move = false
			else :
				for i in $opposite.get_children() :
					i.hiding()
		else :
			if not new_move :
				
				if $"auto" :
					for i in $"auto".get_children() :
						var add:int
						if i.is_in_group("auto with") :
							add = 90
						if i.is_in_group("auto opposite") :
							add = -90
						if i.is_in_group("auto 2 ways") :
							add = 180
						i.rotation_degrees = new_angle(i.rotation_degrees , add)
				
				for i in $teleportes.get_children() :
					i.transform()
				
				for i in $opposite.get_children() :
					#i.again = false
					i.signaling()
					
				for i in $portes.get_children() :
					for k in i.get_children() :
						if k.is_in_group("source"): k.on_off()
				
				if $rocks :
					for i in $rocks.get_children():
						if i.touch : i.spake()
				
				for i in $fires.get_children() :
					i.firing()
				
				for i in $squares.get_children():
					if i.is_in_group("timer square"):
						if i.n: 
							if one_move: i.n -= 1
						else :
							if one_move: i.remove()

				new_move = true
				stop = true
				
				if (rest_red == num_red_flag) and (num_red == num_red_flag) : 
					if (rest_green == num_green_flag) and (num_green == num_green_flag) :
						if (rest_blue == num_blue_flag) and (num_blue == num_blue_flag) :
							#print("you win")
							win = true
							$"../..".finish()
							#$Timer.start(0.4)
				if not win :
					for i in $flags.get_children():
						if i.is_in_group("secret") :
							unlock = i.open_lvl()
							if unlock : $"../..".open_secret_lvl()
		
# Called every frame. 'delta' is the elapsed time since the previous frame.

func set_steps(n:float) -> Vector2 :
	var v:Vector2 = Vector2.ZERO
	var dir:int = int(round(n/90.0))*90
	match dir:
		90 : v = Vector2(0,1)
		-90 : v = Vector2(0,-1)
		0 : v = Vector2(1,0)
		_ : v = Vector2(-1,0)
	return v


func new_angle(n,m:int) -> int :
	n = int(round(n/90.0))*90
	n += m
	while n > 200 or n == 270 or n == 360 :
		n -= 360
	while n < -200 or n == -270 or n == -360 or n == -180:
		n += 360
	return n

func stars_collected() :
	for i in $star.get_children() :
		if i.collect : 
			num_stars += 1
			i.collect = false

func wait(n:float):
	$Timer.start(n)
	await $Timer.timeout



func _on_timer_timeout() -> void:
	if rep :
		rep -= 1
		var obj = preload("res://sub scenes/finish.tscn").instantiate()
		obj.position.x = x
		$"../../finish".add_child(obj)
		x -= 600
		$Timer.start(0.2) 
	
	pass # Replace with function body.






















func new_box(x,y:int) -> void :
	var box = load("res://sub scenes/box.tscn").instantiate()
	box.position = Vector2(x,y)
	num_box += 1
	box.name = "box_"+str(num_box)
	$boxes.add_child(box)
	pass
	
func new_green_player(x,y:int) -> void :
	var player = load("res://sub scenes/green_player.tscn").instantiate()
	player.position = Vector2(x,y)
	num_player += 1
	player.name = "green_player_"+str(num_player)
	$player.add_child(player)
	pass
	
func new_red_player(x,y:int) -> void :
	var player = load("res://sub scenes/red_player.tscn").instantiate()
	player.position = Vector2(x,y)
	num_player += 1
	player.name = "red_player_"+str(num_player)
	$player.add_child(player)
	pass
	
func new_green_flag(x,y:int) -> void :
	var flag = load("res://sub scenes/green_flag.tscn").instantiate()
	flag.position = Vector2(x,y)
	num_flag += 1
	num_green_flag += 1
	flag.name = "green_flag_"+str(num_flag)
	$flags.add_child(flag)
	pass
	
func new_red_flag(x,y:int) -> void :
	var flag = load("res://sub scenes/red_flag.tscn").instantiate()
	flag.position = Vector2(x,y)
	num_flag += 1
	num_red_flag += 1
	flag.name = "red_flag_"+str(num_flag)
	$flags.add_child(flag)
	pass
	
func new_motor(x,y:int,r:float) -> void :
	var motor = load("res://sub scenes/motor.tscn").instantiate()
	motor.position = Vector2(x,y)
	motor.rotation_degrees = r
	num_motor += 1
	motor.name = "motor_"+str(num_motor)
	$motors.add_child(motor)
	pass
	
func new_iron(x,y:int) -> void :
	var obj = load("").instantiate()
	obj.position = Vector2(x,y)
	num_iron += 1
	obj.name = "iron_"+str(num_iron)
	$irons.add_child(obj)
	pass
	
func new_stop(x,y:int) -> void :
	var obj = load("res://sub scenes/stop.tscn").instantiate()
	obj.position = Vector2(x,y)
	num_stop += 1
	obj.name = "stop_"+str(num_stop)
	$stop.add_child(obj)
	pass

func delete() :
	for j in $boxes.get_children():
		j.queue_free()
	num_box = 0
	pass
