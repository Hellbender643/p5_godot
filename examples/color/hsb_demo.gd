extends P5Canvas

var hue = 0.0

func setup():
	pass

func draw():
	background(255)
	
	# 色相環を描画
	for i in range(360):
		var x = i * (width / 360.0)
		stroke_hsb(i, 100, 100)
		stroke_weight(2)
		line(x, 50, x, 150)
	
	# 彩度グラデーション
	for i in range(100):
		var x = i * (width / 100.0)
		fill_hsb(0, i, 100)  # 赤の彩度グラデーション
		no_stroke()
		rect(x, 180, width / 100.0 + 1, 100)
	
	# 明度グラデーション
	for i in range(100):
		var x = i * (width / 100.0)
		fill_hsb(240, 100, i)  # 青の明度グラデーション
		no_stroke()
		rect(x, 300, width / 100.0 + 1, 100)
	
	# アニメーションする円
	fill_hsb(hue, 80, 90)
	stroke_hsb(hue, 100, 50)
	stroke_weight(3)
	circle(width / 2, 450, 80)
	
	hue += 1
	if hue >= 360:
		hue = 0
	
	# 説明テキスト
	fill(0)
	text_size(14)
	text("Hue spectrum (0-360)", 10, 30)
	text("Saturation gradient (red)", 10, 170)
	text("Brightness gradient (blue)", 10, 290)
	text("Animated HSB circle", 10, 420)
