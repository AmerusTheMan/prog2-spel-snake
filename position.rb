class Position
  attr_reader :x, :y  
  attr_writer :x, :y

  def initialize(x, y)
    @x = x
    @y = y

  end

  def + (position)
    Position.new(x+position.x, y+position.y)
  end

  def - (position)
    Position.new(x-position.x, y-position.y)
  end

  def == (position)
    x==position.x and y==position.y
  end

end
