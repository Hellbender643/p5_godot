# P5Canvas テスト

このディレクトリにはP5Canvasライブラリのテストが含まれています。

## テストの種類

### Unit Tests (`tests/unit/`)

GUT（Godot Unit Testing）フレームワークを使用した自動化テストです。

#### 実行方法

1. GUTアドオンがインストールされていることを確認
2. Godotエディタで「テスト」パネルを開く
3. 「Run All」または個別テストを実行

#### テストファイル

- `test_p5_canvas_basic.gd` - 基本機能（色管理、キャンバスサイズ）
- `test_p5_canvas_shapes.gd` - カスタムシェイプ機能
- `test_p5_canvas_transform.gd` - 座標変換とスタック管理
- `test_p5_canvas_input.gd` - マウス・キーボード入力
- `test_p5_canvas_math.gd` - 数学関数（noise）
- `test_p5_canvas_lifecycle.gd` - ライフサイクルとメソッド存在確認

#### テストの書き方

```gdscript
extends GutTest

var canvas: P5Canvas

func before_each():
    canvas = P5Canvas.new()
    add_child(canvas)

func after_each():
    canvas.queue_free()

func test_something():
    assert_eq(canvas.width, 800, "説明")
```

### Visual Tests (`tests/visual/`)

目視確認用のビジュアルテストです。実際にGodotで実行して描画結果を確認します。

#### 実行方法

1. 各`.gd`ファイルに対応する`.tscn`を作成（未作成の場合）
2. Godotエディタでシーンを実行
3. 描画結果を目視確認

#### テストファイル

**基本図形:**
- `test_circle.gd` - 円の描画テスト
- `test_rect.gd` - 四角形の描画テスト
- `test_line.gd` - 線の描画テスト
- `test_colors.gd` - 色変換のテスト

**拡張図形:**
- `test_shapes.gd` - ellipse, triangle, quad, point
- `test_curves.gd` - arc, bezier, curve
- `test_custom_shape.gd` - カスタムシェイプ

**変換・入力:**
- `test_transform.gd` - 座標変換のテスト
- `test_mouse.gd` - マウス入力のテスト
- `test_keyboard.gd` - キーボード入力のテスト

## テスト実行の推奨順序

### 1. Unit Tests（自動）

```bash
# すべてのユニットテストを実行
GUTで「Run All」をクリック
```

期待される結果: すべてのテストが緑色（PASS）

### 2. Visual Tests（手動）

#### 基本機能の確認
1. `test_circle.gd` - 様々な円が表示される
2. `test_rect.gd` - 様々な四角形が表示される
3. `test_line.gd` - 様々な線が表示される
4. `test_colors.gd` - RGB、グレースケール、透明度のテスト

#### 拡張機能の確認
5. `test_shapes.gd` - 楕円、三角形、四角形、点
6. `test_curves.gd` - 円弧、ベジェ曲線、スプライン曲線
7. `test_custom_shape.gd` - カスタムシェイプ（星、ハート、螺旋）

#### インタラクションの確認
8. `test_transform.gd` - 回転・拡大縮小するアニメーション
9. `test_mouse.gd` - マウス追従、クリック検出
10. `test_keyboard.gd` - キー入力の検出と履歴表示

## トラブルシューティング

### Unit Testsが失敗する場合

1. **P5Canvasが見つからない**
   - `src/p5_canvas.gd`が存在し、`class_name P5Canvas`が定義されているか確認

2. **アサーションエラー**
   - エラーメッセージを確認
   - 期待値と実際の値を比較

3. **Transform関連のエラー**
   - `get_viewport()`が`null`でないことを確認
   - シーンツリーに追加されているか確認

### Visual Testsが動作しない場合

1. **.tscnファイルが存在しない**
   - 手動で作成するか、サンプルを参考に作成

2. **エラーが表示される**
   - Godotのエラーログを確認
   - スクリプトの構文エラーをチェック

3. **何も描画されない**
   - `_ready()`と`_draw()`が呼ばれているか確認
   - デバッガでブレークポイントを設置

## テストカバレッジ

### 実装済み機能のカバー率

| カテゴリ | Unit Tests | Visual Tests | カバー率 |
|---------|-----------|--------------|---------|
| 色管理 | ✅ | ✅ | 100% |
| 基本図形 | ⚠️ | ✅ | 80% |
| 拡張図形 | ⚠️ | ✅ | 70% |
| 座標変換 | ✅ | ✅ | 100% |
| 入力処理 | ✅ | ✅ | 90% |
| 数学関数 | ✅ | ❌ | 60% |

⚠️ = 部分的にカバー、✅ = 完全カバー、❌ = 未カバー

## 今後の追加予定

- [ ] 描画結果のピクセル単位でのテスト
- [ ] パフォーマンステスト
- [ ] メモリリークのテスト
- [ ] エッジケースのテスト
- [ ] 統合テスト

---

更新日時: 2025-11-25
