extends TextureButton
var play = false
var start = false
var zoom = true
var num:int
var secret:bool 
const w = 1.0

@onready var menu = $"../../.."
@onready var global = $"../../../.."
@onready var lvlmenu = $"../.."
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$num.text = str(num)
	$zoom.play("visible")
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	if start :
		if (lvlmenu.part == (num - 1) / 24 + 1 and not lvlmenu.secret and not secret) or (lvlmenu.secret_part == (num - 1) / 16 + 1 and lvlmenu.secret and secret):
			visible = true
		else :
			visible = false
		var b = (not lvlmenu.secret and not secret and lvlmenu.part == (num - 1) / 24 + 1)
		b = b  or (lvlmenu.secret and secret and lvlmenu.secret_part == (num - 1) / 16 + 1)
		if zoom and menu.page == 2 and b :
			$zoom.stop()
			$zoom.play("visible")
			zoom = false
		if menu.page != 2 or not b: zoom = true 
		
		if (lvlmenu.unlock >= num and not secret) or ( secret and lvlmenu.unlock_secret[num - 1] ) :
			play = true
			self_modulate.v = 1
			$lock.visible = false
		else :
			play = false
			self_modulate.v = 0.6
			$lock.visible = true
	$num.visible = not $lock.visible
	
	if secret and global.stars_secret[num-1] :
		$completed.visible = true
	else:
		$completed.visible = false
		
	if not secret and global.stars[num-1] :
		$stars.frame = 3 - global.stars[num-1]
		$stars.visible = true
	else:
		$stars.visible = false
		
		
	pass




func _on_choose_level_pressed() -> void:
	if menu.page == 2 and not global.move: 
		$click.play()
		if play : # and not secret :
			global.transforming()
			await get_tree().create_timer(w).timeout
			$"../../../..".start_level(num,secret)
			$"../../../..".pause = false
			menu.page = 3
	pass # Replace with function body.
