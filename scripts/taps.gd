extends Label

var s:String 
var txt:String = ""
var i:int = 0
var b:bool = true
var start:bool = false
var y:int
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	y = position.y
	s = text
	text = ""
	$Timer.start(1.5)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if start :
		var n = Time.get_ticks_msec()/200.0
		position.y = y + 10 * sin(n)
		#if $"..".win : queue_free()
		if i < s.length() and b:
			while i < s.length() and s[i] != ' ' : 
				txt = txt + s[i]
				i += 1
			txt = txt + ' '
			text = txt
			i += 1
			b = false
			$Timer.start(0.055)
		
			
	pass


func _on_timer_timeout() -> void:
	b = true
	start = true
	pass # Replace with function body.
