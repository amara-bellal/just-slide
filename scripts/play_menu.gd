extends Control

@onready var setting = $"../../../Menu/menu"
@onready var global = $"../../.."
@onready var time_remaind: Label = $"solution bloc/TextureRect/wait/time remaind"
@onready var wait: Label = $"solution bloc/TextureRect/wait"

const w = 1.0
const wait_time = 30#3600 * 30
const dir = preload("res://sub scenes/levels/menu/step.tscn")

var out:bool = true 
var b1 = true
var b2 = true
var show_sol = false
var remeind_time:float
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	show_sol = global.get_meta("show_sol")
	if show_sol :
		for i in $"solution bloc/TextureRect/solutions".get_children():
			i.queue_free()
			
		for i in global.solutions[global.num - 1] :
			var step = dir.instantiate()
			step.get_child(0).rotation_degrees = i
			$"solution bloc/TextureRect/solutions".add_child(step)
	
	
	
	global.focusAll(self)
	$list3.position.x = -78
	$"win menu".visible = false
	$list2/Label.text = "المرحلة  "+str($"../../..".num)
	$"win menu/TextureRect/Label".text = "المرحلة  "+str($"../../..".num)+"  اكتملت"
	if global.secret : 
		$"win menu/TextureRect/Label".text = "المرحلة السرية  "+str($"../../..".num)+"  اكتملت"
	$"secret unlock/TextureRect/Label".text = "تم فتح المرحلة السرية  "+str(global.unlock_secret_lvl()+1)
	$"secret unlock/TextureRect/home".position.x = 248.75 + 75
	$"secret unlock/TextureRect/levels".position = $"secret unlock/TextureRect/home".position + Vector2(150,0)
	$"secret unlock/TextureRect/restart".position = $"secret unlock/TextureRect/home".position + Vector2(300,0)
	$list4.visible = global.secret and global.best_score[global.num - 1] 
	if $list4.visible : $list4/Label.text = "الأفضل :  " + str( global.best_score[global.num - 1] )
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if get_parent().failed and not $restart/TextureRect/light.is_playing(): 
		$restart/TextureRect/light.play("red light")
	
	var m1 = global.mission1
	var m2 = global.mission2
	var m3 = global.mission3
	
	
	$"win menu/TextureRect/star1".visible = not global.secret
	$"win menu/TextureRect/star2".visible = $"win menu/TextureRect/star1".visible
	$"win menu/TextureRect/star3".visible = $"win menu/TextureRect/star1".visible
	
	$"win menu/TextureRect/score".visible = global.secret
	$"win menu/TextureRect/best score".visible = global.secret
	
	if global.secret :
		$"win menu/TextureRect/score".text = "عدد الحركات  :  " + str(global.number_moves())
		$"win menu/TextureRect/best score".text = "أفضل عدد حركات  :  " + str(global.best_score[global.num - 1])
	
	if m1 :
		$"win menu/TextureRect/star1/mission".modulate = Color.GREEN
		$"win menu/TextureRect/star1/yes".visible = true
		$"win menu/TextureRect/star1/no".visible = false
	else :
		$"win menu/TextureRect/star1/mission".modulate = Color.RED
		$"win menu/TextureRect/star1/yes".visible = false
		$"win menu/TextureRect/star1/no".visible = true
		
	if m2 :
		$"win menu/TextureRect/star2/mission".modulate = Color.GREEN
		$"win menu/TextureRect/star2/yes".visible = true
		$"win menu/TextureRect/star2/no".visible = false
	else :
		$"win menu/TextureRect/star2/mission".modulate = Color.RED
		$"win menu/TextureRect/star2/yes".visible = false
		$"win menu/TextureRect/star2/no".visible = true
		
	if m3 :
		$"win menu/TextureRect/star3/mission".modulate = Color.GREEN
		$"win menu/TextureRect/star3/yes".visible = true
		$"win menu/TextureRect/star3/no".visible = false
	else :
		$"win menu/TextureRect/star3/mission".modulate = Color.RED
		$"win menu/TextureRect/star3/yes".visible = false
		$"win menu/TextureRect/star3/no".visible = true
		
	
	if $"..".win and b2:
		if b1 : 
			out = false
			b1 = false
			$"win menu/TextureRect".position.x = -1000
			$"win menu/move".play("enter")
			$"win menu".visible = true
		if out:
			b2 = false
			$"win menu/move".stop()
			$"win menu/move".play("out")
	
	if $"..".unlock and b2 and not $"..".win:
		if b1 : 
			out = false
			b1 = false
			$"secret unlock/TextureRect".position.x = -1000
			$"secret unlock/move".play("enter")
			$"secret unlock".visible = true
		if out:
			b2 = false
			$"secret unlock/move".stop()
			$"secret unlock/move".play("out")
	
	
	
	var n_star = $"../../..".num_stars
	var max_star = $"../../..".all_stars
	
	$list3/Label.text = str(n_star)+" / "+str(max_star)
	
	if n_star < max_star :
		$list3/Label.modulate = Color.WHITE
	else:
		$list3/Label.modulate = Color.GREEN
	
	$list3.visible = not global.secret
		
	var n = $"..".number_of_moves
	var m =$"..".current_moves
	
	if global.secret :
		$list/Label.text = str(m)
	else:
		$list/Label.text = str(m)+" / "+str(n)
	if m > n and not global.secret :
		$list/Label.modulate = Color.RED
	else:
		if global.mission1 and not global.secret :
			$list/Label.modulate = Color.LIME_GREEN
		else :
			$list/Label.modulate = Color.WHITE
	
	if $"../../../Menu".page != 3 : $"../../..".pause = false
	
	#if $"../../..".pause :
		#$"setting menu".visible = true
	#else :
		#$"setting menu".visible = false
		
	
	var hslide :HSlider= $"setting menu/TextureRect/HSlider"
	$"setting menu/TextureRect/HSlider/value".text ="%"+str(int((hslide.value - hslide.min_value)*100 / float(hslide.max_value - hslide.min_value)))
	
	
	if not $"setting menu/TextureRect/sound".button_pressed :
		$"setting menu/TextureRect/HSlider".modulate.v = 0.3
		$"setting menu/TextureRect/HSlider".editable = false
	else:
		$"setting menu/TextureRect/HSlider".modulate.v = 1
		$"setting menu/TextureRect/HSlider".editable = true
	
	
	if  (not global.secret and global.num >= global.max_lvl)  :
		$"win menu/TextureRect/next level".modulate.v = 0.3
		$"win menu/TextureRect/next level".disabled = true
		$"win menu/TextureRect/next level".visible = true
		$"win menu/TextureRect/home".position.x = 248.75
	else:
		if not global.secret :
			$"win menu/TextureRect/next level".modulate.v = 1
			$"win menu/TextureRect/next level".disabled = false
			$"win menu/TextureRect/next level".visible = true
			$"win menu/TextureRect/home".position.x = 248.75
		else :
			$"win menu/TextureRect/next level".visible = false
			$"win menu/TextureRect/home".position.x = 248.75 + 75
			
			
	
	$"win menu/TextureRect/levels".position.x = $"win menu/TextureRect/home".position.x + 150
	$"win menu/TextureRect/restart".position.x = $"win menu/TextureRect/home".position.x + 300
	$"win menu/TextureRect/next level".position.x = $"win menu/TextureRect/home".position.x + 450
	
	if not ( $"setting menu".visible or $"solution bloc".visible):
		if Input.is_action_just_pressed("restart"): 
			$restart.emit_signal("pressed")
		if Input.is_action_just_pressed("skip"): 
			$levels.emit_signal("pressed")
		if Input.is_action_just_pressed("agree") and global.mission1 : 
			$"win menu/TextureRect/next level".emit_signal("pressed")
	else:
		if Input.is_action_just_pressed("skip"): 
			if $"setting menu".visible :
				$"setting menu/TextureRect/back".emit_signal("pressed")
			else:
				$"solution bloc/TextureRect/back".emit_signal("pressed")
				
		if Input.is_action_just_pressed("agree") and $"setting menu".visible:
			$"setting menu/TextureRect/save".emit_signal("pressed") 
		
		
	var show_time = time_sol_not_end()
	$"solution bloc/TextureRect/show".visible = not show_sol and not show_time
	wait.visible = not show_sol and show_time
	$"solution bloc/TextureRect/solutions".visible = show_sol
	
	if wait.visible :
		var remeind = int(remeind_time)
		time_remaind.text = set_str(remeind)
	
	
	pass

func set_str(n:int) -> String :
	var h = n / 3600
	var m =( n % 3600) / 60
	var s = n % 60
	var st:String = ""
	if h < 10 : st += "0"
	if h == 0 : st += "0"
	else : st += str(h)
	st += " : "
	
	if m < 10 : st += "0"
	if m == 0 : st += "0"
	else : st += str(m) 
	st += " : "
	
	if s < 10 : st += "0"
	if s == 0 : st += "0"
	else : st += str(s)
	
	return st

func _on_setting_pressed() -> void:
	if $"setting menu".visible : return
	$click.play()
	$"setting menu/TextureRect/visible".play("visible")
	$"../../..".pause = true
	$"setting menu".visible = true
	change_sound()
	pass # Replace with function body.

func change_sound():
	$"setting menu/TextureRect/HSlider".value = setting.sound
	$"setting menu/TextureRect/sound".button_pressed = setting.sound_0
	$"setting menu/TextureRect/visible".play("visible")

func _on_back_pressed() -> void:
	$"setting menu".visible = false
	$"solution bloc".visible = false
	$"../../..".pause = false
	$click.play()
	#show_sol = false
	pass 


func _on_save_pressed() -> void:
	$"setting menu".visible = false
	$click.play()
	setting.save($"setting menu/TextureRect/HSlider".value,$"setting menu/TextureRect/sound".button_pressed)
	$"../../..".pause = false
	pass # Replace with function body.


func _on_home_pressed() -> void:
	if not global.move:
		global.set_meta("show_sol" , false)
		out = true
		$click.play()
		global.transforming()
		await get_tree().create_timer(w).timeout
		setting.page = 0
		$"../../../Menu".page = 1
		$"..".queue_free()
	pass # Replace with function body.


func _on_levels_pressed() -> void:
	if not global.move:
		global.set_meta("show_sol" , false)
		out = true
		$click.play()
		global.transforming()
		await get_tree().create_timer(w).timeout
		$"../../../Menu".page = 2
		$"..".queue_free()
	pass # Replace with function body.


func _on_restart_pressed() -> void:
	if not global.move:
		out = true
		#if not Input.is_action_pressed("restart"): 
		$click.play()
		global.transforming()
		await get_tree().create_timer(w).timeout
		$"../../..".restart()
		$"..".queue_free()
	pass # Replace with function body.


func _on_next_level_pressed() -> void:
	if  (not global.secret and global.num < global.max_lvl) and not global.move :
		global.set_meta("show_sol" , false)
		out = true
		$click.play()
		global.transforming()
		await get_tree().create_timer(w).timeout
		global.start_level(global.num + 1,global.secret)
	pass # Replace with function body.


func _on_solution_pressed() -> void:
	if $"solution bloc".visible : return
	$"../../..".pause = true
	$"solution bloc".visible = true
	$"solution bloc/TextureRect/visible".play("visible")
	#show_sol = false
	$click.play()
	
	pass # Replace with function body.



func _on_show_pressed() -> void:
	if show_sol : return
	global.goal_time = Time.get_unix_time_from_system() + wait_time
	global.save_star()
	show_sol = true
	global.set_meta("show_sol" , true)
	for i in $"solution bloc/TextureRect/solutions".get_children():
		i.queue_free()
		
	for i in global.solutions[global.num - 1] :
		var step = dir.instantiate()
		step.get_child(0).rotation_degrees = i
		$"solution bloc/TextureRect/solutions".add_child(step)
	$click.play()
	pass # Replace with function body.



func time_sol_not_end():
	remeind_time = global.goal_time  -  Time.get_unix_time_from_system()
	return remeind_time > 0 
	
	
