# Red Colors

![](https://github.com/red-data-tools/red-colors/workflows/CI/badge.svg)

## Description

Red Colors provides a wide array of features for dealing with colors.
This includes conversion between colorspaces, desaturation, and parsing colors.

## Install

```console
$ gem install red-colors
```

## Available colorspaces

- Gray
- RGB
- RGBA
- HSL
- HSLA
- HUSL
- xyY
- XYZ

## Usage

### Grayscale

`Colors::Gray` stores one sRGB level. As with RGB, integers range from 0 to
255, while floats and rationals range from 0 to 1. Converting a color with
`to_gray` preserves its relative luminance.

```ruby
require "colors"

Colors::Gray.new(128).to_rgb.to_hex_string             # => "#808080"
Colors::RGB.new(255, 0, 0).to_gray.to_rgb.to_hex_string # => "#7f7f7f"
```

See the [documentation](https://rubydoc.info/gems/red-colors) for now.

## License

The MIT license. See [`LICENSE.txt`](LICENSE.txt) for details.
