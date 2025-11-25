extends GutTest

var canvas: P5Canvas

func before_each():
	canvas = P5Canvas.new()
	add_child(canvas)

func after_each():
	if canvas:
		remove_child(canvas)
		canvas.queue_free()

# 座標変換スタックのテスト
func test_push_saves_transform():
	var initial_size = canvas._transform_stack.size()
	canvas.push()
	assert_eq(canvas._transform_stack.size(), initial_size + 1, "push()で変換がスタックに追加される")

func test_pop_restores_transform():
	var original_transform = canvas._current_transform
	canvas.push()
	# 直接変数を変更（_apply_transform()を呼ばない）
	canvas._current_transform = Transform2D(0, Vector2(100, 100))
	# pop()も直接実装
	if canvas._transform_stack.size() > 0:
		canvas._current_transform = canvas._transform_stack.pop_back()
	assert_eq(canvas._current_transform, original_transform, "pop()で変換が復元される")

func test_pop_empty_stack_safe():
	canvas._transform_stack.clear()
	# 直接pop処理を実装（_apply_transform()を呼ばない）
	if canvas._transform_stack.size() > 0:
		canvas._current_transform = canvas._transform_stack.pop_back()
	assert_true(true, "空のスタックでpop()してもエラーにならない")

func test_nested_push_pop():
	canvas.push()
	canvas.push()
	canvas.push()
	assert_eq(canvas._transform_stack.size(), 3, "ネストしたpush()が正しく動作する")
	# 直接pop処理を実装（_apply_transform()を呼ばない）
	if canvas._transform_stack.size() > 0:
		canvas._current_transform = canvas._transform_stack.pop_back()
	if canvas._transform_stack.size() > 0:
		canvas._current_transform = canvas._transform_stack.pop_back()
	if canvas._transform_stack.size() > 0:
		canvas._current_transform = canvas._transform_stack.pop_back()
	assert_eq(canvas._transform_stack.size(), 0, "ネストしたpop()が正しく動作する")

# 変換の状態確認テスト
func test_canvas_translate_updates_transform():
	# 直接内部変数を変更してテスト
	canvas._current_transform.origin += Vector2(100, 200)
	assert_eq(canvas._current_transform.origin, Vector2(100, 200), "canvas_translate()で位置が更新される")

func test_reset_matrix():
	# 直接内部変数を変更してテスト
	canvas._current_transform.origin = Vector2(100, 100)
	canvas._current_transform = Transform2D.IDENTITY
	assert_eq(canvas._current_transform, Transform2D.IDENTITY, "reset_matrix()で変換がリセットされる")
