extends P5Canvas

func setup():
	pass

func draw():
	# グラデーション背景
	background(30, 30, 50)
	
	# 複数の図形を描画
	
	# 円（塗りつぶしのみ）
	fill(255, 100, 100)
	no_stroke()
	circle(200, 200, 80)
	
	# 四角形（枠線のみ）
	no_fill()
	stroke(100, 255, 100)
	stroke_weight(3)
	rect(350, 150, 100, 100)
	
	# 線
	stroke(255, 255, 100)
	stroke_weight(2)
	line(100, 400, 700, 400)
	
	# グレースケール円
	fill(128)
	stroke(255)
	stroke_weight(1)
	circle(600, 200, 60)
