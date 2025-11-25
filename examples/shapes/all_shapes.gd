extends P5Canvas

func setup():
	pass

func draw():
	background(240)
	
	# ellipse（楕円）
	fill(255, 100, 150)
	stroke(0)
	stroke_weight(2)
	ellipse(150, 100, 120, 80)
	
	# triangle（三角形）
	fill(100, 200, 255)
	triangle(300, 50, 250, 150, 350, 150)
	
	# quad（四角形）
	fill(150, 255, 150)
	quad(450, 80, 550, 100, 530, 180, 470, 160)
	
	# point（点）
	stroke(255, 0, 0)
	stroke_weight(8)
	for i in range(10):
		point(100 + i * 15, 250)
	
	# arc（円弧）
	fill(255, 200, 100)
	stroke(0)
	stroke_weight(2)
	arc(150, 400, 100, 100, 0, PI)
	
	fill(100, 150, 255)
	arc(300, 400, 100, 100, PI, TAU)
	
	# custom shape（カスタムシェイプ）
	fill(255, 150, 200)
	begin_shape()
	vertex(500, 300)
	vertex(550, 280)
	vertex(580, 320)
	vertex(560, 360)
	vertex(520, 380)
	vertex(480, 350)
	end_shape(true)
	
	# bezier（ベジェ曲線）
	no_fill()
	stroke(255, 0, 255)
	stroke_weight(3)
	bezier(100, 500, 200, 450, 300, 550, 400, 500)
	
	# curve（スプライン曲線）
	stroke(0, 200, 200)
	curve(450, 500, 500, 450, 600, 480, 650, 520)
