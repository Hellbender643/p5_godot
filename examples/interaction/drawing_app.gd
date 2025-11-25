extends P5Canvas

var strokes: Array = []

func setup():
	pass

func draw():
	background(255)
	
	# これまでの軌跡を描画
	for stroke_line in strokes:
		stroke(0)
		stroke_weight(2)
		if stroke_line.size() > 1:
			for i in range(stroke_line.size() - 1):
				var p1 = stroke_line[i]
				var p2 = stroke_line[i + 1]
				line(p1.x, p1.y, p2.x, p2.y)
	
	# 現在のストロークを描画（マウスが押されている場合）
	if mousePressed and strokes.size() > 0:
		var current_stroke = strokes[-1]
		stroke(255, 0, 0)
		stroke_weight(3)
		if current_stroke.size() > 1:
			for i in range(current_stroke.size() - 1):
				var p1 = current_stroke[i]
				var p2 = current_stroke[i + 1]
				line(p1.x, p1.y, p2.x, p2.y)
	
	# 使い方の表示
	fill(0)
	no_stroke()
	# テキスト描画は未実装のため、代わりに円で表現
	# "Click and drag to draw" の代わりに視覚的なヒント
	if strokes.size() == 0:
		fill(128, 128, 128, 100)
		circle(width / 2, height / 2, 100)

func mouse_pressed():
	# 新しいストロークを開始
	var new_stroke = []
	new_stroke.append(Vector2(mouseX, mouseY))
	strokes.append(new_stroke)

func mouse_dragged():
	# 現在のストロークに点を追加
	if strokes.size() > 0:
		var current_stroke = strokes[-1]
		current_stroke.append(Vector2(mouseX, mouseY))

func key_pressed():
	# 'C'キーでクリア
	if key == "C":
		strokes.clear()
