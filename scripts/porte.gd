extends StaticBody2D

var change:bool = false
@export var open:bool 
var b:bool = true
var finish:bool = false
var node:Node2D
var sqr:Node2D = null
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	node = $"../../.."
	$shape.disabled = open
	if open :
		$open.frame = 9
	else :
		$open.frame = 0
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void :
	if (b and change) or (not b and not change) :
		if empty() and not node.rest :
			$shape.disabled = not $shape.disabled
			if not $shape.disabled :
				$open.play_backwards("open")
			else:
				$open.play("open")
			b = not b
		else:
			if   $shape.disabled:
				$open.frame = 8
			else:
				$open.frame = 1
	if not $shape.disabled and sqr and not $open.is_playing() :
		sqr.visible = false
		sqr = null
	pass

func empty() -> bool :
	for i in $point.get_overlapping_bodies() :
		if i.is_in_group("objet") :
			if i.is_in_group("can be damage"):
				i.crushing()
				return true 
			else:
				return false
	for i in $point.get_overlapping_areas() :
		if i.is_in_group("square") :
			sqr = i.get_parent()
			return true
	return true
