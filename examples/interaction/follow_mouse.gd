extends P5Canvas

func setup():
	pass

func draw():
	background(240)
	
	# マウスに追従する円
	fill(255, 100, 150)
	stroke(0)
	stroke_weight(2)
	circle(mouseX, mouseY, 50)
	
	# マウスの前フレーム位置から線を引く
	stroke(100, 150, 255)
	stroke_weight(3)
	line(pmouseX, pmouseY, mouseX, mouseY)
	
	# マウスボタンが押されているときだけ描画
	if mousePressed:
		fill(255, 255, 0)
		no_stroke()
		circle(mouseX, mouseY, 20)
	
	# マウス位置の情報を表示（円で表現）
	fill(0)
	no_stroke()
	# 座標を視覚的に表示
	var x_ratio = mouseX / width
	var y_ratio = mouseY / height
	
	# X位置のバー
	fill(255, 0, 0, 100)
	rect(0, 0, mouseX, 20)
	
	# Y位置のバー
	fill(0, 255, 0, 100)
	rect(0, 0, 20, mouseY)
