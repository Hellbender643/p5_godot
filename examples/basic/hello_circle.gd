extends P5Canvas

func setup():
	pass

func draw():
	# 背景をグレーに
	background(220)
	
	# 赤い円を画面中央に描画
	fill(255, 0, 0)
	stroke(0)
	stroke_weight(2)
	circle(width / 2, height / 2, 100)
