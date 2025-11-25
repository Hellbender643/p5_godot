extends P5Canvas

func setup():
	pass

func draw():
	background(30, 30, 50)
	
	# カスタムシェイプで星を描く
	fill(255, 255, 100)
	stroke(255, 200, 0)
	stroke_weight(2)
	
	begin_shape()
	var cx = width / 2
	var cy = height / 2
	var outer_radius = 100
	var inner_radius = 50
	
	for i in range(10):
		var angle = (i * PI / 5) - PI / 2
		var radius = outer_radius if i % 2 == 0 else inner_radius
		var x = cx + cos(angle) * radius
		var y = cy + sin(angle) * radius
		vertex(x, y)
	
	end_shape(true)
	
	# ハートのような形
	fill(255, 100, 150)
	stroke(200, 50, 100)
	stroke_weight(3)
	
	begin_shape()
	for i in range(100):
		var t = float(i) / 100 * TAU
		var x = 150 + 16 * pow(sin(t), 3)
		var y = 150 - 13 * cos(t) + 5 * cos(2*t) + 2 * cos(3*t) + cos(4*t)
		vertex(x * 3, y * 3)
	end_shape(true)
	
	# 波状の線
	no_fill()
	stroke(100, 200, 255)
	stroke_weight(4)
	
	begin_shape()
	for i in range(50):
		var x = 100 + i * 10
		var y = 400 + sin(i * 0.5) * 30
		vertex(x, y)
	end_shape(false)
