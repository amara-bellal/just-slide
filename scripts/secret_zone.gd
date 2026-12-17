extends Area2D

@onready var wall = $"../../secret wall"
var hiding = false
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	visible = true
	$light.play("light")
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if hiding :
		if wall.modulate.a > 0 :
			wall.modulate.a -= 0.065
			
	pass

func open_lvl() -> bool :
	for i in get_overlapping_bodies():
		if i.is_in_group("player"): 
			if $"../../../..".unlock_secret_lvl() +1 != 11 : i.visible = false
			hiding = true
			return true
	return false
