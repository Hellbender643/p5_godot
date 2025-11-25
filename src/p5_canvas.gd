extends Node2D
class_name P5Canvas

# スタイル管理
var _fill_color: Color = Color.WHITE
var _stroke_color: Color = Color.BLACK
var _stroke_weight: float = 1.0
var _use_fill: bool = true
var _use_stroke: bool = true

# キャンバスサイズ
var width: float = 800
var height: float = 600

# ノイズ生成器
var _noise: FastNoiseLite

# セットアップフラグ
var _setup_called: bool = false
var _first_draw: bool = true

# カスタムシェイプ用
var _shape_vertices: PackedVector2Array = []
var _is_shape_recording: bool = false

# 座標変換スタック
var _transform_stack: Array[Transform2D] = []
var _current_transform: Transform2D = Transform2D.IDENTITY

# マウス入力
var mouseX: float = 0.0
var mouseY: float = 0.0
var pmouseX: float = 0.0
var pmouseY: float = 0.0
var mousePressed: bool = false
var mouseButton: int = -1  # MOUSE_BUTTON_LEFT = 1, RIGHT = 2, MIDDLE = 3

# キーボード入力
var keyPressed: bool = false
var key: String = ""
var keyCode: int = 0

# テキスト設定
var _text_size: int = 16
var _text_align_h: HorizontalAlignment = HORIZONTAL_ALIGNMENT_LEFT
var _text_align_v: VerticalAlignment = VERTICAL_ALIGNMENT_TOP
var _text_font: Font = null

# フレーム管理
var frameCount: int = 0
var _target_frame_rate: float = 60.0
var _is_looping: bool = true
var _draw_was_called: bool = false  # draw()が実際に呼ばれたかの検出用

func _ready():
	# ノイズ生成器の初期化
	_noise = FastNoiseLite.new()
	_noise.noise_type = FastNoiseLite.TYPE_PERLIN
	
	# キャンバスサイズの初期化
	var viewport_size = get_viewport_rect().size
	width = viewport_size.x
	height = viewport_size.y
	
	# setup()はまだ呼ばない（最初の_draw()で呼ぶ）

func _process(_delta):
	# マウス位置の更新
	pmouseX = mouseX
	pmouseY = mouseY
	var mouse_pos = get_global_mouse_position()
	mouseX = mouse_pos.x
	mouseY = mouse_pos.y
	
	queue_redraw()

func _draw():
	# 最初の_draw()でsetup()を呼ぶ（描画コンテキスト内）
	if _first_draw:
		_first_draw = false
		setup()
		_setup_called = true
		# setup()内でno_loop()が呼ばれた場合、draw()をスキップ
		if not _is_looping:
			return
		
		# 最初のフレームでdraw()が何か描画するかチェック
		_draw_was_called = false
		draw()
		# draw()が何も描画しなかった場合は静止画モード
		if not _draw_was_called:
			no_loop()
		return
	
	_current_transform = Transform2D.IDENTITY
	frameCount += 1
	
	draw()

# ユーザーがオーバーライドする関数
func setup():
	pass

func draw():
	pass

# マウスイベント（ユーザーがオーバーライド可能）
func mouse_pressed():
	pass

func mouse_released():
	pass

func mouse_moved():
	pass

func mouse_dragged():
	pass

# キーボードイベント（ユーザーがオーバーライド可能）
func key_pressed():
	pass

func key_released():
	pass

# ============================================================================
# 入力イベントハンドラ
# ============================================================================

func _input(event):
	# マウスボタンイベント
	if event is InputEventMouseButton:
		mouseButton = event.button_index
		if event.pressed:
			mousePressed = true
			mouse_pressed()
		else:
			mousePressed = false
			mouse_released()
	
	# マウス移動イベント
	elif event is InputEventMouseMotion:
		if mousePressed:
			mouse_dragged()
		else:
			mouse_moved()
	
	# キーボードイベント
	elif event is InputEventKey:
		keyCode = event.keycode
		if event.pressed and not event.echo:
			keyPressed = true
			key = OS.get_keycode_string(event.keycode)
			key_pressed()
		elif not event.pressed:
			keyPressed = false
			key_released()

# ============================================================================
# 色管理関数
# ============================================================================

func fill(r, g = null, b = null, a = 255):
	if g == null:
		# 引数1つ: fill(gray)
		_fill_color = Color8(r, r, r, 255)
	elif b == null:
		# 引数2つ: fill(gray, alpha)
		_fill_color = Color8(r, r, r, g)
	elif a == 255:
		# 引数3つ: fill(r, g, b) - デフォルトのaが使われている
		_fill_color = Color8(r, g, b, 255)
	else:
		# 引数4つ: fill(r, g, b, a)
		_fill_color = Color8(r, g, b, a)
	_use_fill = true

func no_fill():
	_use_fill = false

func stroke(r, g = null, b = null, a = 255):
	if g == null:
		# 引数1つ: stroke(gray)
		_stroke_color = Color8(r, r, r, 255)
	elif b == null:
		# 引数2つ: stroke(gray, alpha)
		_stroke_color = Color8(r, r, r, g)
	elif a == 255:
		# 引数3つ: stroke(r, g, b)
		_stroke_color = Color8(r, g, b, 255)
	else:
		# 引数4つ: stroke(r, g, b, a)
		_stroke_color = Color8(r, g, b, a)
	_use_stroke = true

func no_stroke():
	_use_stroke = false

func stroke_weight(weight: float):
	_stroke_weight = weight

func background(r, g = null, b = null, a = 255):
	var bg_color: Color
	if g == null:
		# 引数1つ: background(gray)
		bg_color = Color8(r, r, r, 255)
	elif b == null:
		# 引数2つ: background(gray, alpha)
		bg_color = Color8(r, r, r, g)
	elif a == 255:
		# 引数3つ: background(r, g, b)
		bg_color = Color8(r, g, b, 255)
	else:
		# 引数4つ: background(r, g, b, a)
		bg_color = Color8(r, g, b, a)
	
	draw_rect(Rect2(0, 0, width, height), bg_color)

# ============================================================================
# 基本図形描画
# ============================================================================

func circle(x: float, y: float, diameter: float):
	_draw_was_called = true
	var pos = Vector2(x, y)
	var radius = diameter / 2.0
	
	if _use_fill:
		draw_circle(pos, radius, _fill_color)
	
	if _use_stroke:
		draw_arc(pos, radius, 0, TAU, 32, _stroke_color, _stroke_weight)

func ellipse(x: float, y: float, w: float, h: float):
	_draw_was_called = true
	var pos = Vector2(x, y)
	var radius_x = w / 2.0
	var radius_y = h / 2.0
	
	# 楕円を描画（円を変形させる）
	if _use_fill:
		var points = PackedVector2Array()
		var segments = 32
		for i in range(segments + 1):
			var angle = (float(i) / segments) * TAU
			var px = pos.x + cos(angle) * radius_x
			var py = pos.y + sin(angle) * radius_y
			points.append(Vector2(px, py))
		draw_colored_polygon(points, _fill_color)
	
	if _use_stroke:
		var points = PackedVector2Array()
		var segments = 32
		for i in range(segments + 1):
			var angle = (float(i) / segments) * TAU
			var px = pos.x + cos(angle) * radius_x
			var py = pos.y + sin(angle) * radius_y
			points.append(Vector2(px, py))
		draw_polyline(points, _stroke_color, _stroke_weight)

func rect(x: float, y: float, w: float, h: float):
	_draw_was_called = true
	var rect_shape = Rect2(x, y, w, h)
	
	if _use_fill:
		draw_rect(rect_shape, _fill_color)
	
	if _use_stroke:
		draw_rect(rect_shape, _stroke_color, false, _stroke_weight)

func triangle(x1: float, y1: float, x2: float, y2: float, x3: float, y3: float):
	_draw_was_called = true
	var points = PackedVector2Array([
		Vector2(x1, y1),
		Vector2(x2, y2),
		Vector2(x3, y3)
	])
	
	if _use_fill:
		draw_colored_polygon(points, _fill_color)
	
	if _use_stroke:
		var closed_points = PackedVector2Array([
			Vector2(x1, y1),
			Vector2(x2, y2),
			Vector2(x3, y3),
			Vector2(x1, y1)
		])
		draw_polyline(closed_points, _stroke_color, _stroke_weight)

func quad(x1: float, y1: float, x2: float, y2: float, x3: float, y3: float, x4: float, y4: float):
	var points = PackedVector2Array([
		Vector2(x1, y1),
		Vector2(x2, y2),
		Vector2(x3, y3),
		Vector2(x4, y4)
	])
	
	if _use_fill:
		draw_colored_polygon(points, _fill_color)
	
	if _use_stroke:
		var closed_points = PackedVector2Array([
			Vector2(x1, y1),
			Vector2(x2, y2),
			Vector2(x3, y3),
			Vector2(x4, y4),
			Vector2(x1, y1)
		])
		draw_polyline(closed_points, _stroke_color, _stroke_weight)

func point(x: float, y: float):
	if _use_stroke:
		draw_circle(Vector2(x, y), _stroke_weight / 2.0, _stroke_color)

func line(x1: float, y1: float, x2: float, y2: float):
	_draw_was_called = true
	if _use_stroke:
		draw_line(Vector2(x1, y1), Vector2(x2, y2), _stroke_color, _stroke_weight)

func arc(x: float, y: float, w: float, h: float, start_angle: float, end_angle: float):
	var pos = Vector2(x, y)
	var radius_x = w / 2.0
	var radius_y = h / 2.0
	
	# arcを描画（楕円の一部）
	if _use_fill:
		# 扇形として描画
		var points = PackedVector2Array()
		points.append(pos)
		var segments = 32
		var angle_range = end_angle - start_angle
		for i in range(segments + 1):
			var t = float(i) / segments
			var angle = start_angle + angle_range * t
			var px = pos.x + cos(angle) * radius_x
			var py = pos.y + sin(angle) * radius_y
			points.append(Vector2(px, py))
		draw_colored_polygon(points, _fill_color)
	
	if _use_stroke:
		var points = PackedVector2Array()
		var segments = 32
		var angle_range = end_angle - start_angle
		for i in range(segments + 1):
			var t = float(i) / segments
			var angle = start_angle + angle_range * t
			var px = pos.x + cos(angle) * radius_x
			var py = pos.y + sin(angle) * radius_y
			points.append(Vector2(px, py))
		draw_polyline(points, _stroke_color, _stroke_weight)

# ============================================================================
# カスタムシェイプ
# ============================================================================

func begin_shape():
	_shape_vertices.clear()
	_is_shape_recording = true

func vertex(x: float, y: float):
	if _is_shape_recording:
		_shape_vertices.append(Vector2(x, y))

func end_shape(close: bool = false):
	if not _is_shape_recording:
		return
	
	_is_shape_recording = false
	
	if _shape_vertices.size() < 2:
		return
	
	if _use_fill and _shape_vertices.size() >= 3:
		draw_colored_polygon(_shape_vertices, _fill_color)
	
	if _use_stroke:
		var points = _shape_vertices.duplicate()
		if close and _shape_vertices.size() >= 3:
			points.append(_shape_vertices[0])
		draw_polyline(points, _stroke_color, _stroke_weight)

# ============================================================================
# ベジェ曲線
# ============================================================================

func bezier(x1: float, y1: float, x2: float, y2: float, x3: float, y3: float, x4: float, y4: float):
	var p0 = Vector2(x1, y1)
	var p1 = Vector2(x2, y2)
	var p2 = Vector2(x3, y3)
	var p3 = Vector2(x4, y4)
	
	var points = PackedVector2Array()
	var segments = 20
	
	for i in range(segments + 1):
		var t = float(i) / segments
		var pt = _bezier_point(p0, p1, p2, p3, t)
		points.append(pt)
	
	if _use_stroke:
		draw_polyline(points, _stroke_color, _stroke_weight)

func _bezier_point(p0: Vector2, p1: Vector2, p2: Vector2, p3: Vector2, t: float) -> Vector2:
	var u = 1.0 - t
	var tt = t * t
	var uu = u * u
	var uuu = uu * u
	var ttt = tt * t
	
	var result = uuu * p0
	result += 3 * uu * t * p1
	result += 3 * u * tt * p2
	result += ttt * p3
	
	return result

func curve(x1: float, y1: float, x2: float, y2: float, x3: float, y3: float, x4: float, y4: float):
	# Catmull-Rom スプライン曲線
	var p0 = Vector2(x1, y1)
	var p1 = Vector2(x2, y2)
	var p2 = Vector2(x3, y3)
	var p3 = Vector2(x4, y4)
	
	var points = PackedVector2Array()
	var segments = 20
	
	for i in range(segments + 1):
		var t = float(i) / segments
		var pt = _catmull_rom_point(p0, p1, p2, p3, t)
		points.append(pt)
	
	if _use_stroke:
		draw_polyline(points, _stroke_color, _stroke_weight)

func _catmull_rom_point(p0: Vector2, p1: Vector2, p2: Vector2, p3: Vector2, t: float) -> Vector2:
	var t2 = t * t
	var t3 = t2 * t
	
	var v0 = (p2 - p0) * 0.5
	var v1 = (p3 - p1) * 0.5
	
	return (2 * p1 - 2 * p2 + v0 + v1) * t3 + (-3 * p1 + 3 * p2 - 2 * v0 - v1) * t2 + v0 * t + p1

# ============================================================================
# 座標変換
# ============================================================================

func push():
	_transform_stack.append(_current_transform)

func pop():
	if _transform_stack.size() > 0:
		_current_transform = _transform_stack.pop_back()
		if is_inside_tree() and _setup_called:
			_apply_transform()

func canvas_translate(x: float, y: float):
	_current_transform.origin += Vector2(x, y)
	if is_inside_tree() and _setup_called:
		_apply_transform()

func canvas_rotate(angle: float):
	_current_transform = _current_transform.rotated(angle)
	if is_inside_tree() and _setup_called:
		_apply_transform()

func canvas_scale(x: float, y: float = 0.0):
	if y == 0.0:
		y = x
	_current_transform = _current_transform.scaled(Vector2(x, y))
	if is_inside_tree() and _setup_called:
		_apply_transform()

func reset_matrix():
	_current_transform = Transform2D.IDENTITY
	if is_inside_tree() and _setup_called:
		_apply_transform()

func _apply_transform():
	draw_set_transform(_current_transform.origin, _current_transform.get_rotation(), _current_transform.get_scale())

# ============================================================================
# テキスト描画
# ============================================================================

func text(txt: String, x: float, y: float):
	_draw_was_called = true
	var pos = Vector2(x, y)
	var font = _text_font if _text_font else ThemeDB.fallback_font
	var font_size = _text_size
	
	# テキストのサイズを取得
	var txt_size = font.get_string_size(txt, _text_align_h, -1, font_size)
	
	# アライメントに応じてオフセット調整
	var offset = Vector2.ZERO
	match _text_align_h:
		HORIZONTAL_ALIGNMENT_CENTER:
			offset.x = -txt_size.x / 2
		HORIZONTAL_ALIGNMENT_RIGHT:
			offset.x = -txt_size.x
	
	match _text_align_v:
		VERTICAL_ALIGNMENT_CENTER:
			offset.y = txt_size.y / 2
		VERTICAL_ALIGNMENT_BOTTOM:
			offset.y = txt_size.y
	
	if _use_fill:
		draw_string(font, pos + offset, txt, _text_align_h, -1, font_size, _fill_color)
	
	# 枠線（アウトライン）は未実装

func text_size(size: int):
	_text_size = size

func text_align(align_h: HorizontalAlignment, align_v: VerticalAlignment = VERTICAL_ALIGNMENT_TOP):
	_text_align_h = align_h
	_text_align_v = align_v

func text_font(font: Font):
	_text_font = font

func text_width(txt: String) -> float:
	var font = _text_font if _text_font else ThemeDB.fallback_font
	return font.get_string_size(txt, HORIZONTAL_ALIGNMENT_LEFT, -1, _text_size).x

# ============================================================================
# HSBカラー
# ============================================================================

func color_from_hsb(h: float, s: float, b: float, a: float = 1.0) -> Color:
	# h: 0-360, s: 0-100, b: 0-100, a: 0-1
	return Color.from_hsv(h / 360.0, s / 100.0, b / 100.0, a)

func fill_hsb(h: float, s: float, b: float, a: float = 1.0):
	_fill_color = color_from_hsb(h, s, b, a)
	_use_fill = true

func stroke_hsb(h: float, s: float, b: float, a: float = 1.0):
	_stroke_color = color_from_hsb(h, s, b, a)
	_use_stroke = true

func background_hsb(h: float, s: float, b: float, a: float = 1.0):
	var bg_color = color_from_hsb(h, s, b, a)
	draw_rect(Rect2(0, 0, width, height), bg_color)

# ============================================================================
# フレーム制御
# ============================================================================

func frame_rate(fps: float):
	_target_frame_rate = fps
	Engine.max_fps = int(fps)

func get_frame_rate() -> float:
	return Engine.get_frames_per_second()

func no_loop():
	_is_looping = false
	set_process(false)  # _process()も停止

func loop():
	_is_looping = true
	set_process(true)  # _process()も再開

# ============================================================================
# 数学関数（noise()のみラッパー、他はGodot標準を直接使用）
# ============================================================================

func noise(x: float, y: float = 0.0, z: float = 0.0) -> float:
	if z != 0.0:
		return _noise.get_noise_3d(x, y, z)
	elif y != 0.0:
		return _noise.get_noise_2d(x, y)
	else:
		return _noise.get_noise_1d(x)
