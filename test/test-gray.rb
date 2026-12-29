class ColorsGrayTest < Test::Unit::TestCase
  include TestHelper

  test("integer levels use the same 0..255 scale as RGB") do
    gray = Colors::Gray.new(128)
    assert_equal([128/255r], gray.components)
    assert_equal(Colors::RGB.new(128, 128, 128), gray.to_rgb)
    assert_equal(Colors::Gray.new(128/255r), gray)
    assert_not_equal(Colors::Gray.new(127), gray)
    assert_same(gray, gray.to_gray)
  end

  test("normalized levels and alpha") do
    gray = Colors::Gray.new(0.5)
    assert_equal(0.5r, gray.level)
    assert_equal(Colors::RGBA.new(0.5, 0.5, 0.5, 0.25), gray.to_rgba(alpha: 0.25))
    gray.level = 255
    assert_equal(1r, gray.level)
  end

  test("out of range levels") do
    assert_raise(ArgumentError) { Colors::Gray.new(-1) }
    assert_raise(ArgumentError) { Colors::Gray.new(256) }
    assert_raise(ArgumentError) { Colors::Gray.new(1.1) }
  end

  test("neutral sRGB values round trip exactly") do
    [0, 1, 10, 11, 128, 254, 255].each do |level|
      rgb = Colors::RGB.new(level, level, level)
      assert_equal(rgb, rgb.to_gray.to_rgb)
    end
  end

  test("converting a color preserves its relative luminance") do
    [Colors::RGB.new(255, 0, 0), Colors::RGB.new(0, 255, 0),
     Colors::RGB.new(0, 0, 255), Colors::RGB.new(2, 3, 1)].each do |rgb|
      gray = rgb.to_gray
      assert_in_delta(rgb.to_xyz.y, gray.to_rgb.to_xyz.y, 1e-8)
    end
  end

  test("other color spaces convert through RGB") do
    assert_equal(Colors::Gray.new(0.5), Colors::HSL.new(0, 0.0, 0.5).to_gray)
    assert_raise(NotImplementedError) { Colors::RGBA.new(0, 0, 0, 128).to_gray }
  end

  test("gray in a listed colormap") do
    map = Colors::ListedColormap.new([Colors::Gray.new(64), Colors::Gray.new(192)])
    assert_equal(Colors::RGBA.new(64, 64, 64, 255), map[0])
  end
end
