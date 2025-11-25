extends P5Canvas

var angle1 = 0.0
var angle2 = 0.0
var angle3 = 0.0

func setup():
	pass

func draw():
	background(30, 30, 50)
	
	# 複雑な階層的変換のデモ
	
	# レベル1: 中心で回転する親
	push()
	canvas_translate(width / 2, height / 2)
	canvas_rotate(angle1)
	
	# 親の四角形
	fill(100, 150, 255)
	stroke(255, 200, 100)
	stroke_weight(3)
	rect(-60, -60, 120, 120)
	
	# レベル2: 親に対して相対的に回転する子1
	push()
	canvas_translate(80, 0)
	canvas_rotate(angle2)
	
	fill(255, 100, 150)
	rect(-30, -30, 60, 60)
	
	# レベル3: 子1に対して相対的に回転する孫
	push()
	canvas_translate(50, 0)
	canvas_rotate(angle3)
	
	fill(100, 255, 150)
	rect(-15, -15, 30, 30)
	
	pop()  # 孫終了
	pop()  # 子1終了
	
	# レベル2: 親に対して相対的に回転する子2（反対側）
	push()
	canvas_translate(-80, 0)
	canvas_rotate(-angle2)
	
	fill(255, 200, 100)
	circle(0, 0, 60)
	
	# この子の孫
	push()
	canvas_translate(0, 50)
	canvas_rotate(angle3 * 2)
	canvas_scale(0.5)
	
	fill(200, 100, 255)
	begin_shape()
	for i in range(3):
		var a = i * TAU / 3 - PI / 2
		vertex(cos(a) * 30, sin(a) * 30)
	end_shape(true)
	
	pop()  # この子の孫終了
	pop()  # 子2終了
	
	pop()  # レベル1終了
	
	# 角度を更新
	angle1 += 0.005
	angle2 += 0.03
	angle3 += 0.08
