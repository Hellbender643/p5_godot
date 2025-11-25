extends GutTest

var canvas: P5Canvas

func before_each():
	canvas = P5Canvas.new()
	add_child(canvas)

func after_each():
	if canvas:
		remove_child(canvas)
		canvas.queue_free()

# カスタムシェイプのテスト
func test_begin_shape_initializes():
	canvas.begin_shape()
	assert_true(canvas._is_shape_recording, "begin_shape()でシェイプ記録が開始される")
	assert_eq(canvas._shape_vertices.size(), 0, "begin_shape()で頂点配列がクリアされる")

func test_vertex_adds_point():
	canvas.begin_shape()
	canvas.vertex(100, 200)
	assert_eq(canvas._shape_vertices.size(), 1, "vertex()で頂点が追加される")
	assert_eq(canvas._shape_vertices[0], Vector2(100, 200), "vertex()で正しい座標が追加される")

func test_multiple_vertices():
	canvas.begin_shape()
	canvas.vertex(100, 100)
	canvas.vertex(200, 100)
	canvas.vertex(150, 200)
	assert_eq(canvas._shape_vertices.size(), 3, "複数のvertex()で頂点が追加される")

func test_end_shape_stops_recording():
	canvas.begin_shape()
	canvas.vertex(100, 100)
	canvas.end_shape()
	assert_false(canvas._is_shape_recording, "end_shape()でシェイプ記録が終了する")

func test_vertex_outside_shape_ignored():
	canvas.vertex(100, 100)
	assert_eq(canvas._shape_vertices.size(), 0, "begin_shape()前のvertex()は無視される")
