require "gosu"
require_relative "snake"
require_relative "position"

class Game < Gosu::Window
  def initialize(window_size=480, grid_size=20)
    super(window_size, window_size)
    @grid = 

    snake_start_pos = Position.new(grid_size/2, grid_size/2)
    @snake = Snake.new(snake_start_pos)
  end

  

  def snake_can_move
    
  end

  def update 
    
  end

  def draw
    
  end

end

game = Game.new
game.show