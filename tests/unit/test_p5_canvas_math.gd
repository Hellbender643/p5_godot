extends GutTest

var canvas: P5Canvas

func before_each():
	canvas = P5Canvas.new()
	add_child(canvas)

func after_each():
	if canvas:
		remove_child(canvas)
		canvas.queue_free()

# noiseのテスト
func test_noise_returns_value():
	var n = canvas.noise(0.5)
	assert_typeof(n, TYPE_FLOAT, "noise()がfloatを返す")

func test_noise_1d():
	var n1 = canvas.noise(0.5)
	var n2 = canvas.noise(0.5)
	assert_eq(n1, n2, "同じ入力で同じ値を返す")

func test_noise_2d():
	var n = canvas.noise(0.5, 1.0)
	assert_typeof(n, TYPE_FLOAT, "noise(x, y)がfloatを返す")

func test_noise_3d():
	var n = canvas.noise(0.5, 1.0, 1.5)
	assert_typeof(n, TYPE_FLOAT, "noise(x, y, z)がfloatを返す")

func test_noise_range():
	var n = canvas.noise(0.5)
	assert_between(n, -1.0, 1.0, "noiseの値が-1.0から1.0の範囲内")

func test_noise_different_inputs():
	var n1 = canvas.noise(0.5)
	var n2 = canvas.noise(1.5)
	assert_ne(n1, n2, "異なる入力で異なる値を返す")

# FastNoiseLiteの初期化テスト
func test_noise_generator_initialized():
	assert_not_null(canvas._noise, "ノイズ生成器が初期化されている")
	assert_eq(canvas._noise.noise_type, FastNoiseLite.TYPE_PERLIN, "ノイズタイプがPERLINに設定されている")
