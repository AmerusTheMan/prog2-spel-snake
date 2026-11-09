class Position
  attr_reader :x, :y  
  attr_writer :x, :y

  def initialize(x, y)
    @x = x
    @y = y

  end

  def + (position)
    raise(ArgumentError, "position must be of Position class") unless position.is_a?(Position)
    Position.new(x+position.x, y+position.y)
  end

  def - (position)
    raise(ArgumentError, "position must be of Position class") unless position.is_a?(Position)
    Position.new(x-position.x, y-position.y)
  end

  def == (position)
    raise(ArgumentError, "position must be of Position class") unless position.is_a?(Position)
    x==position.x and y==position.y
  end

  def * (scalar)
    raise(ArgumentError, "scalar must be numeric") unless scalar.is_a?(Numeric)
    Position.new(x*scalar, y*scalar)
  end

  def to_s
    "x=#{x}, y=#{y}"
  end

end
