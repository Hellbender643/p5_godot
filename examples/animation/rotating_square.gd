extends P5Canvas

var angle = 0.0

func setup():
	pass

func draw():
	background(120, 30, 50)
	
	# 画面中央に移動
	push()
	canvas_translate(width / 2, height / 2)
	
	# 回転
	canvas_rotate(angle)
	
	# 四角形を描画
	fill(100, 150, 255)
	stroke(255, 200, 100)
	stroke_weight(3)
	rect(-50, -50, 100, 100)
	
	# 中心点を表示
	fill(255, 0, 0)
	no_stroke()
	circle(0, 0, 10)
	
	pop()
	
	# 角度を更新
	angle += 0.02
	
	# 情報表示
	fill(255)
	no_stroke()
	# text関数は未実装なのでコメントアウト
	# text("Angle: " + str(angle), 10, 20)
