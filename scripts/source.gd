extends Area2D
var node:Node2D
var off:bool = true
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	node = $"../../.."
	$"power light".play("light")
	pass # Replace with function body.


func on_off():
	if is_charging() :
		if off :
			off = false
			$"on power".play("on")
			for i in get_node("..").get_children() :
				if i.is_in_group("portes") :
					i.change = not i.change
					i.empty()
	pass


func is_charging() -> bool :
	for i in get_overlapping_bodies() :
		if i.is_in_group("power") :
			if not node.rest : 
				i.fix = true
				return true
	return false
