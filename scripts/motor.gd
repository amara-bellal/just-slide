extends Area2D

var back:int 
var damage:bool = false
var crash:bool = false
var except:String = ""
var collide:String = "" 
var i:int = 0
var j:int = 0 
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$"motor motion".play("motor")
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	return
	if j and not $"motor motion".is_playing() :
		$"motor motion".play("motor")
		j -= 1
	if not j and not $"motor motion".is_playing() : $"motor motion".frame = 1
	pass 

func obj_can_move(body,obj: Node2D) -> bool :
	var my_mask = body.its_mask()
	if body.is_in_group("motor"): 
		change_group(body,obj)
		
		var mask = obj.its_mask()
		body.set_layer(mask)
		body.collide = obj.collide
		body.except = obj.except
		body.name = obj.name
		body.crash = obj.crash
		body.damage = obj.damage
		body.back = obj.back
		body.i = int(obj.i/4)*4
	
	
	var b:bool = $ray.can_i_move(body) and $ray2.can_i_move(body) and $ray3.can_i_move(body) and $ray4.can_i_move(body)
	#if is_in_group("motor") : print("************  ",$ray.can_i_move(body)," ",$ray2.can_i_move(body)," ",$ray3.can_i_move(body)," ",$ray4.can_i_move(body))	
	body.set_layer(my_mask)
	return b


func set_layer(mask) :
	$ray.collision_mask = mask

func its_mask() ->  int :
	return $ray.collision_mask


func change_group(body,obj:Node2D) -> void :
	for i in body.get_groups(): if i != &"motor" : body.remove_from_group(i)
	for i in obj.get_groups(): body.add_to_group(i)

func _on_body_entered(body: Node2D) -> void:
	#j = 2
	pass # Replace with function body.
