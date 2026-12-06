require "gosu"
require_relative "snake"
require_relative "position"
require_relative "gridsquares"

class Game < Gosu::Window
  def initialize(window_size=480, grid_size=20, tick_speed = 20)
    super(window_size, window_size, update_interval: 1000/tick_speed)
    
    snake_start_pos = Position.new(grid_size/2, grid_size/2)
    @snake = Snake.new(snake_start_pos, length=10)

    @square_size = window_size/grid_size
    @grid_size = grid_size
    @grid = update_grid
  end

  def turn
    @snake.turn_left if Gosu.button_down?(Gosu::KB_A)
    @snake.turn_right if Gosu.button_down?(Gosu::KB_D)

  end

  def snake_can_move
    target_snake_position = @snake.position+@snake.current_direction

    #handle negative indexing
    if target_snake_position.x < 0 or target_snake_position.y < 0
      return false
    end

    #nil indicates out of bounds
    begin
      target_square = @grid[target_snake_position.y][target_snake_position.x]
    rescue NoMethodError
      target_square = nil
    end

    if target_square == nil or target_square.is_a?(SnakeSquare)
      return false
    end

    return true
  end

  def update_grid
    #create base grid
    grid = Array.new(@grid_size) {Array.new(@grid_size) {GridSquare.new(Gosu::Color::BLACK)}}

    #apply snake
    @snake.body.each do |position|
      grid[position.y][position.x] = SnakeSquare.new
    end

    return grid
  end

  def draw_grid()
    @grid.each_with_index do |row, row_index|
      row.each_with_index do |square, col_index|
        Gosu.draw_rect(
          col_index*@square_size,
          row_index*@square_size,
          @square_size,
          @square_size,
          square.color
        )
        
        #write out square coords for debugging
        #Gosu::Font.new(10).draw("x=#{col_index}\ny=#{row_index}", col_index*@square_size, row_index*@square_size, 1, 1, 1, Gosu::Color::BLACK)
      end
    end
  end

  def update 
    turn

    if not snake_can_move
      exit
    else
      @snake.move
    end
    
    @grid = update_grid
    
  end


  def draw
    draw_grid

  end

end

game = Game.new(window_size=480, grid_size=20, tick_speed=10)
game.show

