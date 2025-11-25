extends P5Canvas

var red = 0

func setup():
	#background(240)
	#circle(100, 100, 50)
	pass
	
func draw():
	background(240)
	fill(red, 50, 230, 255)
	rect(100, 100, 100, 100)
	red += 1
	
	print(red)
	if red >= 255:
		no_loop()
