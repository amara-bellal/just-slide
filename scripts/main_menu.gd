extends Node2D


# Called when the node enters the scene tree for the first time.
@onready var global = $"../.."
@onready var image :Sprite2D = $slogan
@onready var title = $title

var warning:bool = false
var x:float
var posy:float
var posx:float
var scl:float = 8.0
var top1:int
var top2:int
const first_pos = 15
var page:int = 0
var sound:float
var sound_0:bool
var f:FileAccess

func _ready() -> void:
	
	f = FileAccess.open("user://setting_data.txt",FileAccess.READ)
	if f :
		sound = f.get_var()
		sound_0 = f.get_var()
		f.close()
	else :
		f = FileAccess.open("user://setting_data.txt",FileAccess.WRITE)
		sound = 0
		sound_0 = true
		f.store_var(sound)
		f.store_var(sound_0)
	if sound_0: AudioServer.set_bus_volume_db(0,sound)
	else : AudioServer.set_bus_volume_db(0,-80)
	f.close()
		
	
	$setting/TextureRect/HSlider.scrollable = true
	$setting/TextureRect/sound.button_pressed = true 
	top1 = $"main menu/crited/Label".position.y
	top2 = $"main menu/crited/TextureRect".position.y
	posy = image.position.y - 50
	posx = title.position.x
	var b:bool = false
	var pos :Vector2 
	for i in $"main menu".get_children():
		if b :
			pos.y += 100
			i.position = pos
		else:
			b= true
			pos =  i.position
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if $"..".page == 1 :
		visible = true
	else: 
		visible =false
	
	x = Time.get_ticks_msec()/500.0
	image.rotation_degrees = 15 * sin(x)
	scl = 0.8*cos(x /1.5)+8
	image.scale = Vector2(scl,scl)
	image.position.y = posy + sin(1 + x) * 60
	title.position.x = posx + cos(1.5 + 0.6*x) * 30

	#for i in $"main menu".get_children():
		#for j in i.get_children():
			#if $"..".button_pressed :
				#j.position.y = first_pos + 5
			#else:
				#j.position.y = first_pos
	var hslide :HSlider= $setting/TextureRect/HSlider
	$setting/TextureRect/HSlider/value.text ="%"+str(int(($setting/TextureRect/HSlider.value - hslide.min_value)*100 / float(hslide.max_value - hslide.min_value)))
	
	
	
	
	if page == 2:
		$setting.visible = true 
	else:
		$setting.visible = false 

	if page == 3:
		$credit.visible = true 
	else:
		$credit.visible = false
		
	if page == 4:
		if Input.is_action_just_pressed("skip"): 
			$"quit agree/TextureRect/no".emit_signal("pressed")
		if Input.is_action_just_pressed("agree"): 
			$"quit agree/TextureRect/yes".emit_signal("pressed")
		$"quit agree".visible = true 
	else:
		if Input.is_action_just_pressed("skip") and page == 0 and $"..".page == 1: 
			$"main menu/quit".emit_signal("pressed")
		$"quit agree".visible = false 
		
	
		
		
	if page == 2 and warning:
		$"remove agree".visible = true 
	else:
		$"remove agree".visible = false
	
	if not $setting/TextureRect/sound.button_pressed :
		$setting/TextureRect/HSlider.modulate.v = 0.3
		$setting/TextureRect/HSlider.editable = false
	else:
		$setting/TextureRect/HSlider.modulate.v = 1
		$setting/TextureRect/HSlider.editable = true
		
	if $"..".page != 3:
		$"../..".pause = false


	

	pass


func when_i_quit_from_this_game() -> void:
	if not global.move :
		$Click.play()
		page = 4
		$"quit agree/visible".stop()
		$"quit agree/visible".play("visible")
	pass # Replace with function body.


func _on_crited_pressed() -> void:
	$Click.play()
	page = 3
	$credit/visible.play("visible")
	pass # Replace with function body.


func _on_settings_pressed() -> void:
	if not global.move :
		$Click.play()
		page = 2
		$setting/TextureRect/HSlider.value = sound
		$setting/TextureRect/sound.button_pressed = sound_0
		$setting/TextureRect/visible.play("visible")
	pass # Replace with function body.

func change_sound():
	$setting/TextureRect/HSlider.value = sound
	$setting/TextureRect/sound.button_pressed = sound_0
	$setting/TextureRect/visible.play("visible")

func _on_levels_pressed() -> void:
	if not global.move :
		$Click.play()
		$"..".page = 2
	pass # Replace with function body.


func _on_back_from_credit_of_game_pressed() -> void:
	if not global.move :
		page = 0
		$Click.play()
	pass # Replace with function body.


func _no_pressed() -> void:
	if not global.move :
		page = 0
		$Click.play()
	pass # Replace with function body.


func _yes_pressed() -> void:
	if not global.move :
		$Click.play()
		get_tree().quit()
	pass # Replace with function body.


func _on_save_pressed() -> void:
	f = FileAccess.open("user://setting_data.txt",FileAccess.WRITE)
	sound = $setting/TextureRect/HSlider.value
	if sound == $setting/TextureRect/HSlider.min_value : sound = -80
	sound_0 = $setting/TextureRect/sound.button_pressed
	f.store_var(sound)
	f.store_var(sound_0)
	f.close()
	if sound_0: AudioServer.set_bus_volume_db(0,sound)
	else : AudioServer.set_bus_volume_db(0,-80)
	$Click.play()
	page = 0
	pass # Replace with function body.

func save(value:float , b:bool):
	f = FileAccess.open("user://setting_data.txt",FileAccess.WRITE)
	sound = value
	if sound == $setting/TextureRect/HSlider.min_value : sound = -80
	sound_0 = b
	f.store_var(sound)
	f.store_var(sound_0)
	f.close()
	if sound_0: AudioServer.set_bus_volume_db(0,sound)
	else : AudioServer.set_bus_volume_db(0,-80)
	$Click.play()


func _on_remove_data_pressed() -> void:
	warning = true
	$"remove agree/visible".play("visible")
	$Click.play()
	pass # Replace with function body.


func _on_agree_remove_pressed() -> void:
	global.delete_data()
	f = FileAccess.open("user://setting_data.txt",FileAccess.WRITE)
	sound = 0
	sound_0 = true
	f.store_var(sound)
	f.store_var(sound_0)
	if sound_0: AudioServer.set_bus_volume_db(0,sound)
	else : AudioServer.set_bus_volume_db(0,-80)
	f.close()
	$setting/TextureRect/HSlider.value = sound
	$setting/TextureRect/sound.button_pressed = sound_0
	warning = false
	$Click.play()
	$"../levels menu".part = 1
	pass # Replace with function body.


func _on_skip_remove_pressed() -> void:
	if not global.move :
		$Click.play()
		warning = false
	pass # Replace with function body.
