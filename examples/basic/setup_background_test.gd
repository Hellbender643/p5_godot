extends P5Canvas

func setup():
	# setup()内で描画するだけ
	background(100, 150, 200)
	
	# 図形も描画可能
	fill(255, 200, 100)
	circle(width / 4, height / 2, 150)
	
	fill(100, 255, 150)
	rect(width * 3 / 4 - 75, height / 2 - 75, 150, 150)
	
	fill(255)
	text_size(24)
	text_align(HORIZONTAL_ALIGNMENT_CENTER, VERTICAL_ALIGNMENT_TOP)
	text("Setup Only - Auto Static Mode", width / 2, 50)
	
	# no_loop()を呼ばなくてもOK！

func draw():
	# 空のdraw() → 自動的に静止画モードになる
	pass

