extends GutTest

var canvas: P5Canvas

func before_each():
	canvas = P5Canvas.new()
	add_child(canvas)

func after_each():
	if canvas:
		remove_child(canvas)
		canvas.queue_free()

# テキスト設定のテスト
func test_text_size():
	canvas.text_size(32)
	assert_eq(canvas._text_size, 32, "text_size()でサイズが設定される")

func test_text_align():
	canvas.text_align(HORIZONTAL_ALIGNMENT_CENTER, VERTICAL_ALIGNMENT_CENTER)
	assert_eq(canvas._text_align_h, HORIZONTAL_ALIGNMENT_CENTER, "水平アライメントが設定される")
	assert_eq(canvas._text_align_v, VERTICAL_ALIGNMENT_CENTER, "垂直アライメントが設定される")

func test_text_width():
	var w = canvas.text_width("Test")
	assert_gt(w, 0.0, "text_width()が正の値を返す")

# HSBカラーのテスト
func test_color_from_hsb():
	var color = canvas.color_from_hsb(0, 100, 100, 1.0)  # 赤
	assert_typeof(color, TYPE_COLOR, "color_from_hsb()がColorを返す")
	assert_almost_eq(color.r, 1.0, 0.01, "赤成分が正しい")

func test_fill_hsb():
	canvas.fill_hsb(120, 100, 100)  # 緑
	assert_true(canvas._use_fill, "fill_hsb()で塗りつぶしが有効化される")
	assert_almost_eq(canvas._fill_color.g, 1.0, 0.01, "緑成分が正しい")

func test_stroke_hsb():
	canvas.stroke_hsb(240, 100, 100)  # 青
	assert_true(canvas._use_stroke, "stroke_hsb()で枠線が有効化される")
	assert_almost_eq(canvas._stroke_color.b, 1.0, 0.01, "青成分が正しい")

# フレーム制御のテスト
func test_frame_count_initial():
	assert_eq(canvas.frameCount, 0, "frameCountの初期値は0")

func test_frame_rate_setting():
	canvas.frame_rate(30)
	assert_eq(canvas._target_frame_rate, 30.0, "frame_rate()で目標FPSが設定される")

func test_get_frame_rate():
	var fps = canvas.get_frame_rate()
	assert_typeof(fps, TYPE_FLOAT, "get_frame_rate()がfloatを返す")
