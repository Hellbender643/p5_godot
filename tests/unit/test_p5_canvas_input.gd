extends GutTest

var canvas: P5Canvas

func before_each():
	canvas = P5Canvas.new()
	add_child(canvas)

func after_each():
	if canvas:
		remove_child(canvas)
		canvas.queue_free()

# マウス入力のテスト
func test_mouse_initial_values():
	assert_eq(canvas.mouseX, 0.0, "mouseXの初期値は0")
	assert_eq(canvas.mouseY, 0.0, "mouseYの初期値は0")
	assert_eq(canvas.pmouseX, 0.0, "pmouseXの初期値は0")
	assert_eq(canvas.pmouseY, 0.0, "pmouseYの初期値は0")
	assert_false(canvas.mousePressed, "mousePressedの初期値はfalse")
	assert_eq(canvas.mouseButton, -1, "mouseButtonの初期値は-1")

func test_mouse_position_updates():
	# マウス位置を手動で設定
	canvas.mouseX = 100.0
	canvas.mouseY = 200.0
	assert_eq(canvas.mouseX, 100.0, "mouseXが更新される")
	assert_eq(canvas.mouseY, 200.0, "mouseYが更新される")

func test_mouse_pressed_state():
	canvas.mousePressed = true
	assert_true(canvas.mousePressed, "mousePressedがtrueに設定される")
	canvas.mousePressed = false
	assert_false(canvas.mousePressed, "mousePressedがfalseに設定される")

# キーボード入力のテスト
func test_keyboard_initial_values():
	assert_false(canvas.keyPressed, "keyPressedの初期値はfalse")
	assert_eq(canvas.key, "", "keyの初期値は空文字列")
	assert_eq(canvas.keyCode, 0, "keyCodeの初期値は0")

func test_keyboard_state():
	canvas.keyPressed = true
	canvas.key = "A"
	canvas.keyCode = 65
	assert_true(canvas.keyPressed, "keyPressedがtrueに設定される")
	assert_eq(canvas.key, "A", "keyが設定される")
	assert_eq(canvas.keyCode, 65, "keyCodeが設定される")
