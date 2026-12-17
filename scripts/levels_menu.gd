extends Node2D

const posx = 137+30
const posy = 160+27.5
const space = 10
const scl = 2
const max_lvl= 120
const max_secret_lvl= 16

@onready var global = $"../.."

var secret_button:bool = false
var secret:bool = false
var part:int  = 1
var secret_part:int  = 1
var x:int = posx
var y:int = posy
var unlock:int 
var unlock_secret:Array = []
var new:bool 

func _ready() -> void:
	
	load_lvl()
	unlock = 120   # this time
	secret = false
	var i:int = 0
	for n in range(0,max_lvl) :
		var button = load("res://sub scenes/levels/menu/level_button.tscn").instantiate()
		button.position = Vector2(x,y)
		button.secret = false
		button.num = n+1
		$levels.add_child(button)
		button.start = true
		x += 50*scl + space 
		
		if (n+1)%24 == 0 :
			y = posy-(55*scl+space)
			i += 1
		if (n+1)%8 == 0: 
			x = posx #+ i*1400
			y += 55*scl+space
	
	x = posx
	y = posy + (space + 55 * scl)/2
	
	for n in range(0,max_secret_lvl) :
		var button = load("res://sub scenes/levels/menu/level_button.tscn").instantiate()
		button.position = Vector2(x,y)
		button.secret = true
		button.num = n+1
		$levels.add_child(button)
		button.start = true
		x += 50*scl + space 
		
		if (n+1)%16 == 0 :
			y = posy - (space + 55 * scl)/2
			i += 1
		if (n+1)%8 == 0: 
			x = posx #+ i*1400
			y += 55*scl+space
	
		pass
		
	$home.position.y = 536
	$"secret levels".position.y = $home.position.y
	$"secret levels".position.x = 585
	$"normal levels".position = $"secret levels".position
	$"secret levels".visible = true
	$title.visible = true
	#$Camera2D.position.x += 1400*4
	
	if unlock <= max_lvl :
		part = (unlock - 1) / 24 + 1
	
	
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if not new : $"secret levels/new".visible = false
	
	$title2.visible = not $title.visible
	$"normal levels".visible = not $"secret levels".visible and secret_button
	
	secret_button = secret_lvl_exist()
	
	if secret_button:
		$home.position.x = 320
		if not secret : 
			$"secret levels".visible = true
		else:
			$"secret levels".visible = false
	else:
		$"secret levels".visible = false
		$home.position.x = 452
	
	if $"..".page == 2 :
		visible = true
	else: 
		visible =false
	
	if (part == 1 and not secret) or (secret_part == 1 and secret):
		$prev.visible = false
		$prev.disabled = true
		$prev/TextureRect.modulate.v = 0.3
	else:
		$prev.visible = true
		$prev.disabled = false
		$prev/TextureRect.modulate.v = 1
	
	if ( part == (max_lvl - 1)/24 +1 and not secret) or ( secret_part == (max_secret_lvl - 1)/16 +1 and secret):
		$next.visible = false
		$next.disabled = true
		$next/TextureRect.modulate.v = 0.3
	else :
		$next.visible = true
		$next.disabled = false
		$next/TextureRect.modulate.v = 1
	
	if Input.is_action_just_pressed("skip") and $"..".page == 2 : 
		$home.emit_signal("pressed")
	
	if Input.is_action_just_pressed("left") and $"..".page == 2 and not global.move: 
		$prev.emit_signal("pressed")
		
	if Input.is_action_just_pressed("right") and $"..".page == 2 and not global.move: 
		$next.emit_signal("pressed")
	
	pass

	
func secret_lvl_exist() -> bool :
	for i in unlock_secret:
		if i : return true
	return false

func _on_next_pressed() -> void:
	if $next.visible and not global.move :
		$next/click.play()
		if not secret : part += 1
		else: secret_part += 1
	pass # Replace with function body.


func _on_prev_pressed() -> void:
	if $prev.visible and not global.move :
		$prev/click.play()
		if not secret : part -= 1 
		else : secret_part -= 1
	
	pass # Replace with function body.




func _on_home_pressed() -> void:
	if not global.move :
		$home/click.play()
		$"..".page = 1
	pass # Replace with function body.


func _on_secret_levels_pressed() -> void:
	if not global.move :
		$title.visible = false
		$"secret levels".visible = false
		$"secret levels/click".play()
		secret = true
		new = false
		save_lvl()
	pass # Replace with function body.


func _on_normal_levels_pressed() -> void:
	if not global.move :
		$title.visible = true
		$"secret levels".visible = true
		$"normal levels/click".play()
		secret = false
	pass # Replace with function body.
	
	

func load_lvl():
	var f = FileAccess.open("user://info_levels.txt",FileAccess.READ)
	if f :
		unlock = f.get_var()
		unlock_secret = f.get_var()
		while len(unlock_secret) < max_secret_lvl : unlock_secret.append(false)
		new = f.get_var()
		f.close()
	else : 
		create_file()

func create_file():
	var f = FileAccess.open("user://info_levels.txt",FileAccess.WRITE)
	unlock_secret.clear()
	$title.visible = true
	secret_button = false
	secret = false
	unlock = 1
	for j in range(0,max_secret_lvl):
		unlock_secret.append(false)
	new = true
	
	f.store_var(unlock)
	f.store_var(unlock_secret)
	f.store_var(new)
	f.close()


func save_lvl():
	var f = FileAccess.open("user://info_levels.txt",FileAccess.WRITE)
	
	f.store_var(unlock)
	f.store_var(unlock_secret)
	f.store_var(new)
	f.close()
