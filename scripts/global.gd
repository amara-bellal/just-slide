extends Node2D

const up = -90
const right = 0
const down = 90
const left = 180


var time_sol:float
var goal_time:float

var rep = 3
var x = -1000
var pause = false
var move = false
var num:int
var secret:bool
var num_stars:int = 0
var all_stars:int
var win:bool
var stars :Array = []
var stars_secret :Array = []
var best_score : Array = []
var max_lvl
var max_secret_lvl
var mission1:bool = false
var mission2:bool = false
var mission3:bool = false
var levels_pos:Array = [8,15,21,30,37,44,51,59,66,74,79,88,97,103,106,114]
var solutions:Array = []


func _ready() -> void:
	set_meta("show_sol" , false)
	focusAll(self)
	pause = false
	max_lvl = $"Menu/levels menu".max_lvl
	max_secret_lvl = $"Menu/levels menu".max_secret_lvl
	for i in range(max_lvl):
		solutions.append([])
	solutions = set_solutions(solutions).duplicate()
	load_star()
	pass


func focusAll(node:Node):
	if node is TextureButton :
		node.focus_mode = Control.FOCUS_NONE
	for i in node.get_children():
		focusAll(i)


func load_star():
	var f = FileAccess.open("user://info_stars.txt",FileAccess.READ)
	if f :
		stars = f.get_var()
		stars_secret = f.get_var()
		var best_score_lite = f.get_var()
		if best_score_lite : best_score = best_score_lite
		else :
			for i in range(0,max_secret_lvl) :
				best_score.append(0)
			f.store_var(best_score)
		
			
		while len(stars) < max_lvl : stars.append(0)
		while len(stars_secret) < max_secret_lvl : stars_secret.append(false)
		while len(best_score) < max_secret_lvl : best_score.append(0)
		
		var goal = f.get_var()
		if goal : goal_time = goal
		else : goal_time = 0
		f.close()
	else :
		create_file()
		
		
	
	

func create_file() :
	var f = FileAccess.open("user://info_stars.txt",FileAccess.WRITE)
	stars.clear()
	stars_secret.clear()
	best_score.clear()
	goal_time = 0
	for i in range(0,max_lvl) :
		stars.append(0)
	for i in range(0,max_secret_lvl) :
		stars_secret.append(false)
	for i in range(0,max_secret_lvl) :
		best_score.append(0)
	f.store_var(stars)
	f.store_var(stars_secret)
	f.store_var(best_score)
	f.store_var(goal_time)
	f.close()

func number_moves() -> int :
	return $levels.get_child(0).current_moves


func save_star() :
	var f = FileAccess.open("user://info_stars.txt",FileAccess.WRITE)
	f.store_var(stars)
	f.store_var(stars_secret)
	f.store_var(best_score)
	f.store_var(goal_time)
	f.close()


func transforming():
	if not move : $Timer2.start(2.0)
	move = true
	
		
	x = -1000
	rep = 3
	$Timer.start(0.01)
	
	
func finish():
	if not secret:
		$"Menu/levels menu".unlock = max( $"Menu/levels menu".unlock , num + 1)
		$"Menu/levels menu".save_lvl()

func _on_timer_timeout() -> void:
	if rep :
		rep -= 1
		var obj = preload("res://sub scenes/finish.tscn").instantiate()
		obj.position.x = x
		$finish.add_child(obj)
		x -= 600
		$Timer.start(0.15) 
	pass # Replace with function body.

func start_level(n:int,b:bool):
	num = n
	secret = b
	var lvl:Node2D
	delete_lvl()
	if not b:
		lvl = load("res://sub scenes/levels/level_"+str(n)+".tscn").instantiate()
	else:
		lvl = load("res://sub scenes/levels/secret levels/secret_level_"+str(n)+".tscn").instantiate()
	$levels.add_child(lvl)
	pause = false
	$"Menu/levels menu".part = (n - 1) / 24 + 1

func delete_lvl():
	for i in $levels.get_children():
		i.queue_free()

func restart():
	var n = num
	var b = secret
	var lvl:Node2D
	if not b:
		lvl = load("res://sub scenes/levels/level_"+str(n)+".tscn").instantiate()
	else:
		lvl = load("res://sub scenes/levels/secret levels/secret_level_"+str(n)+".tscn").instantiate()
	$levels.add_child(lvl)
	pause = false


func star():
	var n=0
	if mission1: n += 1
	if mission2: n += 1
	if mission3: n += 1
	if secret :
		if best_score[num - 1] :
			best_score[num - 1] = min( best_score[num - 1] , number_moves())
		else:
			best_score[num - 1] = number_moves()
		stars_secret[num - 1] = true
	else :
		stars[num - 1] = max(n,stars[num - 1])
	save_star()


func _on_timer_2_timeout() -> void:
	move = false
	pass # Replace with function body.
	
func unlock_secret_lvl() -> int :
	for i in range(0,len(levels_pos)):
		if num == levels_pos[i]: return i
	return 0

func open_secret_lvl():
	$"Menu/levels menu".unlock_secret[ unlock_secret_lvl()] = true
	$"Menu/levels menu".save_lvl()

func delete_data():
	create_file()
	$"Menu/levels menu".create_file()

func set_solutions(a:Array) -> Array:
	a[0] = [up,right]
	a[1] = [left , down ,left , up , right , up ,left , up]
	a[2] = [ up , right ,down , right , down , left]
	a[3] = [ up , right , down , right , up , left , down , left , up , right , down , left]
	a[4] = [right , up , right , down , left , down , up , right , up , left , down , left, 
			up , left , up]
	a[5] = [up , right , up ,left , up , down, right , up , left , down , left , down , right  ,
			up , left , up ]
	a[6] = [left , up , left , right]
	a[7] = [up , left , down , right , down , left , up]
	a[8] = [left , down , left , right , down , right]
	a[9] = [ right , left]
	a[10] = [left , up , right , up , left , down , left , up  , down , left , up , right , right,
			 left , down , right , up , left , down , right , down , right]
	a[11] = [up , right , down , left , up , left , up , right , up , left , down , right , down ,
			 right , up , left , right , down , left ,  up , left , up ,left , up , left , down ,
			 right , up , right , down , left , up]
	a[12] = [right , up , left , down , up , left , down , right , left , up , right , up , right ,
			 down , right , up , right , down , left ,  down]
	a[13] = [up , right , up , left ,down , left]
	a[14] = [right , down]
	a[15] = [up ,right , down , right , down , left , right , up , left , up , left , down , right,
			 up , right , up , left , up , left , down , left ,down , left , right  ]
	a[16] = [down , right , up , left]
	a[17] = [right , up , right , up , left , down , right , up , right , down , right, up , left, up]
	a[18] = [right , down ,left ,up ,right ,up ,right ,down ,right ,up ,left ,down ,left ,up ,right ,
			up ,left ,down, right , down ,left , up ,right , up , left , down , left]
	a[19] = [up , right , up , left , down , right , down , right , up , right , up , left , down , 
			 right , down , left , down , left , down , right , down, left , up , right , up ,
			  left , up , right , up , left]
	a[20] = [right , down , left , up , right , up , left , down , left , down , right , up , right ,
			 down , right , up , left , down , right , down , right , down , right , up , left , up,
			 right , down ]
	a[21] = [left , left , right , right , down]
	a[22] = [right , up , right , up , left , left , down , down , left]
	a[23] = [right , down , up , right , down , down , right , up]
	a[24] = [up , right , down , left , up , right , up , right , left , down]
	a[25] = [down , right , up , left , up , right , down , left , up , left , up , right]
	a[26] = [left , up , right , down , up , right , up , left , down , up , right , down]
	a[27] = [ up , right , down , up ,right , up , left , right , down , up , right , down , up ,
			  right , up , right , down , right , left, down , left , up , left , right , up , right ,
			  down ,up, right, up , down , right , up  , right ]
	a[28] = [ down , left , up , left , right , down , left , up]
	a[29] = [ right , right , right , right , right]
	a[30] = [ down , right , up , left , up , left , right, down , left , up , left]
	a[31] = [right , up , up , right , down]
	a[32] = [left , right , down , up , left , up , right , down , left]
	a[33] = [down , left , up , right , down , left , left , down , left , up , left , down , right ,
			 up , down , right , up , right , down , left , right , left , up , right , up , left , 
			 down , right , left , right , up , left ]
	a[34] = [right , up , right , down , left , up , right  , down , left, down , left , up , right, up , 
			 left , up , right  , up , left , down , left , up , right , up, left , down , right , up,
			  right , down , left , up , right ,left , down , left]
	a[35] = [down , right , left , down , right , down , right , up , right , up]
	a[36] = [left , down , right , up , left , down , right , down , up , right , down , up , left , down ,
			 left , up , up , right , down , up , right , up , left]
	a[37] = [ up , right , down , right , up , left , down , right , up , down , left , up , left , down , right]
	a[38] = [up , left , up , left , down , left , up , right , down , right , down , left , up , left , down ,
			 right , down , right , up , left , right , up , left , down , right , left ]
	a[39] = [ up , right , down , right , up , right ,down , right , down , left , up , left , left , down ,
			  left , down, right , up  , left , left , down , left , up , right , right , down , right , down ]
	a[40] = [right , up , left , down , left , up , right]
	a[41] = [up , right , down , left , down , right , up , right , down , left , down , left , up , down  ,
			 right , up , left , up , right , left , up , right ]
	a[42] = [up , left , down , left , up  , right  ,up , left , down , right , up , right , down , left , up ,
			 left , down, left , up , right , down , right , up , left, up , left , down , left , up , left,
			 down , left , up ,left , down , up , right , up , left, down , right , up , left , down , right , 
			 up , left , down , right , up ]
	a[43] = [left , right , up , left , right , down , up , left ,right , down , up , left , left , up , right ,
			 down , up , left , left , up , right , down , right , down , left , up ]
	a[44] = [left , right , left , down , up , up , up ,right]
	a[45] = [up , up , up ,down , down , up , left , down , right]
	a[46] = [up , left , down , right , up , left , right , down ,left , up ,up, left , up , right , down,
			 up , right , down , right , up , up , down , right , up,up, left , down , left , left , left , 
			 up, left , left , left , left , up , right , up , left , down , down , right , up , left , down , 
			 down , down  , down , left , up , right , down , down , right , right , left , up]
	a[47] = [up ,left  ,right , right , down , down , left , up , right , down , right  ,right , up , left , down ,
			 right ]
	a[48] = [down , right , down , left , down , left , up , down , right , left , up , left , left , down , down ,
			 right , down , right , up , left , right , up , down , up , right , down, left]
	a[49] = [ up , right , down  ,down]
	a[50] = [up , right , down , left ,down ,right , down, up , left , up ,right , left , down ,right ,up , left ,
			 right, up , right , down , right , up , down , right , left , down , right , up , left ,up , left , 
			 down ,right , up , left]
	a[51] = [right , down ,left ,up , right , up , left , down , right , up , right , up , left , down , right ,
			 down , left , up , left , down , right , down , right , left , up , left , down , left , down , left ,
			 up , left , down , right , down , left , up , right , down , left]
	a[52] = [left , up  ,right , down, right , down , left ,up , right ,down , left , up , left , right, up, right,
			 right , up , down , right , up , down , left , up , left , down , right ,up ,  down , left , up , up , 
			 right , right , down , right , right , up , up , left]
	a[53] = [ right , down , right ,left ,right , left , right ,up , right]
	a[54] = [down , right , up , down , up , left , down , up , down , up ,left , down , right , down , right , 
			 left , right , down , left , up]
	a[55] = [right , up , left , down , left , up, down , left , down , left , down , left , up , left , up , 
			 left , up , right , down , right , up , right , up , left , up , left , down , left]
	a[56] = [right , up , left ,up ,left ,right, left , right , up ,left , left ,up ,left ,up ,left ,down ,left,
			 down ,right ,down ,up ,left ,down ,right , up ,left , down ,down ,up ,left , down ,left]
	a[57] = [right , down , left , up , right , up , up , down , left , left , down , down , down , right , down,
			 up , right , up , up , up , left , down , down , down , left , up , right , right , up , up , up ,
			 up ,left , down ,down , up , left , left , left , up , right]
	a[58] = [up , left , down , right , up ,left , up , right ,left , up , right , down , left ,down , right ,
			 up , left , down, up , right , down , right ,up , left , up , right ,down , right  ,up]
	a[59] = [left , up ,right , down ,right ,right ,down ,left , up ,right , up ,left ,down , up , down ,right ,
			 up , left ,up , right ,up , left , up , down]
	a[60] = [up , right ,down , left ,up , right ,down , right , up , left , down , right , down , left , up ,
			 right ,up , left , up ,down , right , up , right , down , left , up ,right , up]
	a[61] = [up , right , up ,left , right , down , left , left , up , right , down , down , down , up , right , 
			 down , right , left , down , right , up , left , down , left , up , right , down , right , up , down ,
			 left , right , up , right]
	a[62] = [up , right , up , down , right , up ,down, right ,up , down , right ,up ,left , down , down , right ,
			 up , left , up , left , down , left , left , up , right , up , right ,down]
	a[63] = [right , up, right , down , left , up , right , down , right , down , left  ,down , right , right ,
			 up , left , up , down , left , up , right , down , left , down , right , right , left , up , down,
			 left , down , right , up]
	a[64] = [ up , right , left , up , right , down , right , up , down , left , up , left , left , right , 
			  down , up , left , down , right , right , right , down , down , up  , left]
	a[65] = [left , up , left , up , right , down , left , left  , left , down , left ,left , right , up , 
			 right , down , left , down , down , up , up ]
	a[66] = [up , down ,right , up , left , left, right , down , right , up , down , left , up , left , up ,
			 down , left , down , left , up , left , right , left , down , up , right , down , left,
			 up , right , right , up  , left , left]
	a[67] = [up , right , right , up , left , right , right , down , right , down , right , down , right , down,
			 left  ,up ,left , up , right , down , right , right , up]
	a[68] = [up , left , up , right , down , left , right , down , right , down , right , up , left , up , right , 
			 down , left , down , left , down , left , left , down , up , right]
	a[69] = [left , up , left , down , right , up , left , down , left , down , right , left , up , right , 
			 left , right , down , up , left , down , up , right , down , right , up , left , down , right ,
			 up , right , down , left , up ,right , down , left , up , left , right]
	a[70] = [up , left , down , right , left , down , left , up , up , left , up, down , left , down , right , up ,
			 left , right , down , right , down , down , left , up , up , right , right , left , down , left ]
	a[71] = [up , right , up , left , down , left , up , right , up , left , down , left , up , right , up , left ,
			 down , left , up]
	a[72] = [right , down ,right , up , left , up , left , right , up , right , down , right , down , right , up ,
			 left , right , down , left , down , right , up , right , down , left , up , left , down , left , down,
			 right , down , left , up, left , up , right , up , right]
	a[73] = [down , left , up , right , down , right , down , left , down , left , right , up , left , down , up ,
			 right , down , left , up , right , down , left , up , right , down , right , down , left , up ,left,
			 left , up]
	a[74] = [right , down , left , up , left , down , right , up , left , up , left , down , right , up , right , 
			 left , down , right , up , left , up , left , down , left , down , right]
	a[75] = [right,down , left ,up , left , up  , left , down ,left , right , down , left ,up, left , up , right,
			 left , down, right , up , right , left , up , right , up ,left , down , right , left , up , left , up ]
	a[76] = [down , left , up , left , down , right , up , left , down , right , up , left , down , left , up , 
			 left , up , up , up , left]
	a[77] = [down , left , right , up , right , down , right , up , right , up , right , down , left , down, left,
			 up , left , up , right , up , right , up , right , down , left , down , right , down , right , down,
			 left , down , left]
	a[78] = [down , right , up , right , down , right , up , right , up ,right , down , left , up , left , down,
			 left , down , up , left , down , left , down , right, up , left , up , right ,down , right , up , left ,
			  down , right , down , left , up]
	a[79] = [right , up , left , down , right , down , left , up , left , down , up , left , down , down , left ,
			 up , right , up , left , down , right , up , left , down , right , up , left , down , down , right ,
			 down , left]
	a[80] = [up , left , right , down , left , left , right , up , left , down , down , right , up , left , right,
			 down , left , up ]
	a[81] = [left , up , left , down , left , up , right , down , up ,right , down , left , up , left , down ,
			 up , right , right, down , left , down , right , up , right , up , down , left , up , right , right ,
			 down , left ]
	a[82] = [left , down , right , up , left , down , right , up , left , down , right , up , down , left , up ,
			 right , up , right , down , left , up , right]
	a[83] = [right , up , left , down , left , right , down , left , down , left , up , right , down , left , down ,
			 right , up , right , down , left , right , down , right , left , down , right , down , right , up , 
			 left , right , down , left , up , down , right , down , left , down , right , up , left , up , right,
			 down , right , up ]
	a[84] = [down , up ,right , left , right , up , left , down , up , left , up , right , left , up, down , up , 
			 left , down , right , up , right , down , left , up]
	a[85] = [up ,right , up , right , up , left , up , left , down , left , down , right , up , right , up , left,
			 up , left , down , left , down , left , up , left , up , right , down ]
	a[86] = [left , down , right , up , left , left , right , up , left , up , right , down , left , up , right ,
			 up, left , up , down]
	a[87] = [right , right , left , down , right , up , left , left , right , down , left , up , right , down , 
			 left , left , right , up , left , down , up , right , up , down , right , up , left , down , right,
			 down , left , right , up , right , down , up , down , left , up , right , down , left , up , up , down]
	a[88] = [right , down , up , left , right , up , right , down , right , up , left , down , right , down , left,
			 up , down , left , up , right , down , left , up , left , up , left , down]
	a[89] = [right , up , left , up , right , down ,right , down , left , down ,right ,up , right ,down , left, up,
			 right , left ,down , up ,right ,down , left ,down , right , up , left , down , right , up , left, down,
			 left , up , left ,down , right , up , right]
	a[90] = [right , up , down , left , right , down , right , down , left , up , up , left , down , right , up ,
			 right , down , left , up , left , right , right ]
	a[91] = [ left , down, left , up , down , right , down , left , up , down , right , up , left , up , right , 
			  down , left , down , right , down , left , up , left , down , left , up , left , down , right , 
			  down , right , up ]
	a[92] = [ right , up , right , up , right , down , right , up , up , right , up , down , down , left , up , 
			  right , down , up , left , down , down , down , right , down , right , down , down , left , up , 
			  right , up , right , right , right , right , right , right , right , left , down , right , up , 
			  right , up , left , down , right , up , right , up , right , down , right , up , left , down , down,
			  left , down , right , up , right , down , left , down , right , down , right , right , up , right,
			  left , down ]
	a[93] = [down , right , up , left , down , left , up , right , down , right , up , right , up , right , down ,
			 left , up , left , up , left , down , left , down , left , down , left , up , right , down , right , 
			 up , left , up , right , down , left , up , right , up , left , down , right , down , right , up , 
			 right , up , left , down , left]
	a[94] = [right , down , left , down , left , up , right , up , left , up , left , up , right , down , left , 
			 up , right , up , left , up , left , up , left , down , right , up , left , down , right , up , right , 
			 up , left , up ,left ,down ,right ,up , right , up , up ,left ,up ,right ,up , right ,down , left , 
			 down , left , down , right , down ]
	a[95] = [left , up , right , up , down , left , right , left , right , up , right , left , down , up , right ,
			 up , left , right , left , down , up , left , right]
	a[96] = [right , right , up , left , down , right , right , left , up , left , down , right , up , right , up ,
			 left , down , right , up , right , up , left , down , right , up , left , down , right , right , down , 
			 left , up , left , down , right , up , left , down , left , up , right , down]
	a[97] = [left , up , left , down , left , up , right , down , left , up , left , up , right]
	a[98] = [left , down , right , up , left , down , right , down , left , up , left , down , right , down,
			 left , right , up , right , up , left , down , right , down , left , up , left , up , left , up , right,
			  up , left , down , right , down]
	a[99] = [right , up , right , down , left , up , left , down , right , up , left , down , left , up , right , up,
			 right , up , right , up , left , up , left , up , right , down , left , up , left , down , left , down ,
			 left , up , left , up , right , up , left , down , left , up , right , down , left , up , left , up ,
			 right , up , left , up , right , up , left , up , right]
	a[100] = [left , up ,right , down , left , down , left ,up ,right , down ,left ,up , right , down , right , down,
			  right , up , left , down , left , down , right , down , right , up , left , down , right , down , left,
			  down , left , down , right]
	a[101] = [left , down , right , down , right , left , up , left , up , right , down , right , up , right , up , 
			  right , up , left , right , left , down , up , left , left , down , right , down , left , right, left,
			  up , right , down , right , left , down , left , down , left , up , down , left , right , left , down,
			  up]
	a[102] = [left , up , right , down , right , up , down , left , up , left , down , left , right , up , right , 
			  up , left ,down ,right , down , left , up , left , down , right , down , right , left , up , left , 
			  down , right , down , right , up]
	a[103] = [right , up , left , down , right , left , up , right , down , right , right , up , left , down , up,
			  right , down , left , up , right , down , right , up , right]
	a[104] = [up , right , down , up , left , down , left , down , up , left , up , down , right , down , left ,
			  down , up , left , right , left , down ,left , up , left , down , right , up , right , up , right , 
			  down , right , down , right , down , left , down , left , up , left , up , right , down , down , right]
	a[105] = [left , down , right , down , left , down , right , down , left , up , left , up , right , up , right ,
			  down , left , up , left , down , left , down , left , up , right , up , down , right , up , right , 
			  down , right , down , left , up ,right , up]
	a[106] = [right , up , up , left , up , right , left , up , left , down , left , up , right , down , left , up ,
			  up , left , down , up , right , down , right , down , left , up , left , down , right , down , left , 
			  left , up , left , down]
	a[107] = [left , up , left , down , left , left , up , right , up , right , down , right , up , left , down ,
			  right , up , left , down , left , up , left , down , right , up , right , down , right , up , right ,
			  up , left , right]
	a[108] = [up , left , down , left , up , left , up , right , down , left , down , down , right , up , right ,
			  down , left , up , right , down , right , up , right , up , left , right , up , left , down , 
			  left , up , down , down , left , up , right , down , up , right , down ]
	a[109] = [ right , down , left , right , left , up , right , right , right , down , right , up , up , right , 
			   up , up , left , left , left , down , left , up , up , right , left , down , left , down , right ,
			   down , down , down , left ]
	a[110] = [ up , left , down , left , down , right , up , up , left , right , up , left , down , left , up ,
			   right , up , up , left , right , up , right , right , down , down , left , up , down , right , 
			   down , left , up ]
	a[111] = []
	a[112] = [up , right , down , right , up , left , right , down , left , down , right , left]
	a[113] = [down , down , left , up , up , right , down , down , left , right , down , down , left]
	a[114] = []
	a[115] = []
	a[115] = []
	a[116] = []
	a[117] = []
	a[118] = []
	a[119] = []
	
	
	return a
