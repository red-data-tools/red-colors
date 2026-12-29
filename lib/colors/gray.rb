module Colors
  class Gray < AbstractColor
    include Helper

    def initialize(level)
      self.level = level
    end

    attr_reader :level

    def level=(level)
      @level = canonicalize_component(level, :level)
    end

    def components
      [level]
    end

    def ==(other)
      other.is_a?(Gray) && level == other.level
    end

    def to_gray
      self
    end

    def rgb_components
      [level, level, level]
    end

    def to_rgb
      RGB.new(*rgb_components)
    end

    def to_rgba(alpha: 1.0)
      to_rgb.to_rgba(alpha: alpha)
    end
  end
end
