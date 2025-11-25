extends P5Canvas

func setup():
	pass

func draw():
	background(240)
	
	# 基本的なテキスト描画
	fill(0)
	text_size(32)
	text("Hello, P5Canvas!", 50, 50)
	
	# サイズを変更
	text_size(24)
	fill(255, 0, 0)
	text("Red Text", 50, 100)
	
	# 左揃え（デフォルト）
	fill(0)
	text_size(16)
	text_align(HORIZONTAL_ALIGNMENT_LEFT, VERTICAL_ALIGNMENT_TOP)
	text("Left aligned", 50, 150)
	
	# 中央揃え
	text_align(HORIZONTAL_ALIGNMENT_CENTER, VERTICAL_ALIGNMENT_CENTER)
	fill(0, 0, 255)
	text("Center aligned", width / 2, 200)
	
	# 右揃え
	text_align(HORIZONTAL_ALIGNMENT_RIGHT, VERTICAL_ALIGNMENT_TOP)
	fill(0, 255, 0)
	text("Right aligned", width - 50, 250)
	
	# テキスト幅の計算
	text_align(HORIZONTAL_ALIGNMENT_LEFT, VERTICAL_ALIGNMENT_TOP)
	var txt = "Measure me!"
	var w = text_width(txt)
	fill(0)
	text(txt, 50, 300)
	
	# テキストの下に線を引く
	stroke(255, 0, 0)
	stroke_weight(2)
	line(50, 320, 50 + w, 320)
	
	# フレームカウント表示
	fill(100)
	text_size(14)
	text("Frame: " + str(frameCount), 10, height - 20)
	
	# FPS表示
	text("FPS: " + str(int(get_frame_rate())), 10, height - 40)
