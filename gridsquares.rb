require "gosu"

class GridSquare
  attr_reader :color

  def initialize(color)
    raise(ArgumentError, "color must be Gosu::Color") unless color.is_a?(Gosu::Color)

    @color = color

  end

end

class SnakeSquare < GridSquare
  def initialize
    super(Gosu::Color::WHITE)
  end
end

class ObsticleSquare < GridSquare
  def initialize
    super(Gosu::Color::WHITE)
  end
end

class ConsumableSquare < GridSquare
  def initialize
    super(Gosu::Color::WHITE)
  end
end