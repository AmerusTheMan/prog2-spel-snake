require_relative "position"

class Snake
  attr_reader :current_direction, :body
  def initialize(starting_position, length=3)
    raise(ArgumentError, "position must be of Position class") unless starting_position.is_a?(Position)
    raise(ArgumentError, "length must be an intager") unless length.is_a?(Integer)

    @direction_left = Position.new(-1, 0)
    @direction_right = Position.new(1, 0)
    @direction_up = Position.new(0, -1)
    @direction_down = Position.new(0, 1)
    
    @current_direction = @direction_right
    
    @body = create_body(starting_position, length)

    @remaining_body_appends = 0
  end

  def create_body(start_pos, length)
    new_body = []
    for i in 0..length-1
      new_body << start_pos + (current_direction* -i)
    end
    return new_body
  end

  def remove_end(amount=1)
    @body.pop(amount)
  end

  def move
    @body.insert(0, body[0]+@current_direction)
    if @remaining_body_appends >0
      @remaining_body_appends -= 1
    else
      remove_end
    end
  end

  def feed(amount=1)
    @remaining_body_appends += amount
  end

  def position
    body[0]
  end

  def reverse
    @current_direction *= -1
  end

  def turn_left
    new_dir = Position.new(current_direction.y, -current_direction.x)
    @current_direction = new_dir
  end
  
  def turn_right
    new_dir = Position.new(-current_direction.y, current_direction.x)
    @current_direction = new_dir
  end

end

snake = Snake.new(Position.new(0, 0))

