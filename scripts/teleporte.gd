extends Node2D

@export var color_of_platform : Color
@export var color_of_line : Color = Color.WHITE
const time = 0.06
const energy = 0.35
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$zone1/zoom.modulate = color_of_line
	$zone2/zoom.modulate = color_of_line
	$zone1/platform.modulate = color_of_platform
	$zone1/light.modulate = color_of_platform
	$zone2/platform.modulate = color_of_platform
	$zone2/light.modulate = color_of_platform
	$zone1/light.modulate.a = 0
	$zone2/light.modulate.a = 0
	$zone1/light.modulate.s = energy
	$zone2/light.modulate.s = energy
	$zone1/zoom.play("zooming")
	$zone2/zoom.play("zooming")
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if $zone1/light.modulate.a > 0 : $zone1/light.modulate.a -= time 
	if $zone2/light.modulate.a > 0 : $zone2/light.modulate.a -= time 



func transform() :
	var b:bool = true
	
	for i in $zone1.get_overlapping_bodies():
		if i.is_in_group("objet"):
			b = false
			if (not i.is_in_group("mega")) and is_empty($zone2) and i.i:
				light()
				i.global_position = $zone2.global_position
				

	if b :
		for i in $zone2.get_overlapping_bodies():
			if i.is_in_group("objet"):
				if (not i.is_in_group("mega")) and is_empty($zone1) and i.i:
					light()
					i.global_position = $zone1.global_position


func is_empty(area:Area2D) -> bool :
	for i in area.get_overlapping_bodies() + area.get_overlapping_areas():
		if i.is_in_group("objet") or i.is_in_group("square") :
			return false
	return true
	
func light():
	$zone1/light.modulate.a = 1
	$zone2/light.modulate.a = 1
	var line = load("res://sub scenes/line_transform.tscn").instantiate()
	add_child(line)
	line.modulate = color_of_platform
	line.modulate.a = 1
	line.add_point($zone1.position)
	line.add_point($zone2.position)
	
