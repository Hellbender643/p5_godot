extends P5Canvas

var player_x = 400.0
var player_y = 300.0
var player_size = 40.0
var player_speed = 5.0
var trail: Array = []

func setup():
	pass

func draw():
	background(30, 30, 50)
	
	# キーボードで移動（連続入力）
	if Input.is_key_pressed(KEY_LEFT) or Input.is_key_pressed(KEY_A):
		player_x -= player_speed
	if Input.is_key_pressed(KEY_RIGHT) or Input.is_key_pressed(KEY_D):
		player_x += player_speed
	if Input.is_key_pressed(KEY_UP) or Input.is_key_pressed(KEY_W):
		player_y -= player_speed
	if Input.is_key_pressed(KEY_DOWN) or Input.is_key_pressed(KEY_S):
		player_y += player_speed
	
	# 画面端で折り返し
	if player_x < 0:
		player_x = width
	if player_x > width:
		player_x = 0
	if player_y < 0:
		player_y = height
	if player_y > height:
		player_y = 0
	
	# 軌跡を記録
	trail.append(Vector2(player_x, player_y))
	if trail.size() > 50:
		trail.pop_front()
	
	# 軌跡を描画
	no_fill()
	stroke(100, 150, 255, 100)
	stroke_weight(2)
	begin_shape()
	for pos in trail:
		vertex(pos.x, pos.y)
	end_shape(false)
	
	# プレイヤーを描画
	push()
	canvas_translate(player_x, player_y)
	
	# 移動方向に応じて回転
	var vel = Vector2.ZERO
	if Input.is_key_pressed(KEY_LEFT) or Input.is_key_pressed(KEY_A):
		vel.x -= 1
	if Input.is_key_pressed(KEY_RIGHT) or Input.is_key_pressed(KEY_D):
		vel.x += 1
	if Input.is_key_pressed(KEY_UP) or Input.is_key_pressed(KEY_W):
		vel.y -= 1
	if Input.is_key_pressed(KEY_DOWN) or Input.is_key_pressed(KEY_S):
		vel.y += 1
	
	if vel.length() > 0:
		canvas_rotate(vel.angle() + PI / 2)
	
	# 三角形で表現
	fill(100, 255, 150)
	stroke(255, 255, 255)
	stroke_weight(2)
	triangle(0, -player_size/2, -player_size/3, player_size/2, player_size/3, player_size/2)
	
	pop()
	
	# 操作説明（視覚的に）
	fill(255, 255, 255, 200)
	no_stroke()
	# 矢印キーまたはWASDのヒント
	var hint_x = 30
	var hint_y = 30
	circle(hint_x, hint_y, 10)
	circle(hint_x + 30, hint_y, 10)
	circle(hint_x, hint_y + 30, 10)
	circle(hint_x + 30, hint_y + 30, 10)

func key_pressed():
	# スペースキーで軌跡クリア
	if key == "SPACE":
		trail.clear()
	
	# Rキーでリセット
	if key == "R":
		player_x = width / 2
		player_y = height / 2
		trail.clear()
