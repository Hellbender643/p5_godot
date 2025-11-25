extends GutTest

var canvas: P5Canvas

func before_each():
	canvas = P5Canvas.new()
	add_child(canvas)

func after_each():
	if canvas:
		remove_child(canvas)
		canvas.queue_free()

# 色管理のテスト
func test_fill_rgb():
	canvas.fill(255, 128, 64)
	assert_eq(canvas._fill_color, Color8(255, 128, 64, 255), "fill()でRGB色が正しく設定される")

func test_fill_rgba():
	canvas.fill(255, 128, 64, 128)
	assert_eq(canvas._fill_color, Color8(255, 128, 64, 128), "fill()でRGBA色が正しく設定される")

func test_fill_grayscale():
	canvas.fill(128)
	assert_eq(canvas._fill_color, Color8(128, 128, 128, 255), "fill()でグレースケールが正しく設定される")

func test_fill_grayscale_alpha():
	canvas.fill(128, 200)
	assert_eq(canvas._fill_color, Color8(128, 128, 128, 200), "fill()でグレースケール+アルファが正しく設定される")

func test_no_fill():
	canvas.fill(255, 0, 0)
	canvas.no_fill()
	assert_false(canvas._use_fill, "no_fill()で塗りつぶしが無効化される")

func test_stroke_rgb():
	canvas.stroke(255, 128, 64)
	assert_eq(canvas._stroke_color, Color8(255, 128, 64, 255), "stroke()でRGB色が正しく設定される")

func test_stroke_grayscale():
	canvas.stroke(128)
	assert_eq(canvas._stroke_color, Color8(128, 128, 128, 255), "stroke()でグレースケールが正しく設定される")

func test_no_stroke():
	canvas.stroke(255, 0, 0)
	canvas.no_stroke()
	assert_false(canvas._use_stroke, "no_stroke()で枠線が無効化される")

func test_stroke_weight():
	canvas.stroke_weight(5.0)
	assert_eq(canvas._stroke_weight, 5.0, "stroke_weight()で線の太さが設定される")

# キャンバスサイズのテスト
func test_canvas_dimensions():
	assert_gt(canvas.width, 0.0, "widthが正の値である")
	assert_gt(canvas.height, 0.0, "heightが正の値である")
