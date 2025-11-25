extends GutTest

var canvas: P5Canvas

func before_each():
	canvas = P5Canvas.new()
	add_child(canvas)

func after_each():
	if canvas:
		remove_child(canvas)
		canvas.queue_free()

# ライフサイクルのテスト
func test_setup_called_flag():
	# _ready()が自動的に呼ばれるので、少し待ってからチェック
	await get_tree().process_frame
	# setup()はユーザーがオーバーライドするメソッドなので、
	# _setup_calledは_ready()後にtrueになる
	assert_true(canvas._setup_called, "_ready()後に_setup_calledがtrueになる")

func test_canvas_inherits_node2d():
	assert_true(canvas is Node2D, "P5CanvasはNode2Dを継承している")

func test_canvas_has_required_methods():
	assert_has_method(canvas, "setup", "setup()メソッドが存在する")
	assert_has_method(canvas, "draw", "draw()メソッドが存在する")
	assert_has_method(canvas, "fill", "fill()メソッドが存在する")
	assert_has_method(canvas, "stroke", "stroke()メソッドが存在する")
	assert_has_method(canvas, "circle", "circle()メソッドが存在する")
	assert_has_method(canvas, "rect", "rect()メソッドが存在する")
	assert_has_method(canvas, "line", "line()メソッドが存在する")
	assert_has_method(canvas, "canvas_translate", "canvas_translate()メソッドが存在する")
	assert_has_method(canvas, "canvas_rotate", "canvas_rotate()メソッドが存在する")
	assert_has_method(canvas, "canvas_scale", "canvas_scale()メソッドが存在する")
	assert_has_method(canvas, "push", "push()メソッドが存在する")
	assert_has_method(canvas, "pop", "pop()メソッドが存在する")

func test_canvas_has_input_callbacks():
	assert_has_method(canvas, "mouse_pressed", "mouse_pressed()メソッドが存在する")
	assert_has_method(canvas, "mouse_released", "mouse_released()メソッドが存在する")
	assert_has_method(canvas, "mouse_moved", "mouse_moved()メソッドが存在する")
	assert_has_method(canvas, "mouse_dragged", "mouse_dragged()メソッドが存在する")
	assert_has_method(canvas, "key_pressed", "key_pressed()メソッドが存在する")
	assert_has_method(canvas, "key_released", "key_released()メソッドが存在する")

func test_canvas_has_shape_methods():
	assert_has_method(canvas, "ellipse", "ellipse()メソッドが存在する")
	assert_has_method(canvas, "triangle", "triangle()メソッドが存在する")
	assert_has_method(canvas, "quad", "quad()メソッドが存在する")
	assert_has_method(canvas, "point", "point()メソッドが存在する")
	assert_has_method(canvas, "arc", "arc()メソッドが存在する")
	assert_has_method(canvas, "begin_shape", "begin_shape()メソッドが存在する")
	assert_has_method(canvas, "vertex", "vertex()メソッドが存在する")
	assert_has_method(canvas, "end_shape", "end_shape()メソッドが存在する")
	assert_has_method(canvas, "bezier", "bezier()メソッドが存在する")
	assert_has_method(canvas, "curve", "curve()メソッドが存在する")

func test_canvas_has_math_methods():
	assert_has_method(canvas, "noise", "noise()メソッドが存在する")
