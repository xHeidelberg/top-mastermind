require_relative 'engine/checker'
require_relative 'engine/game_flow'
require_relative 'engine/generator'
require "colorize"

# Main where initial transaction
class Main
  def initialize
    @checker = Checker.new
    @generator = Generator.new
    @game_flow = Gameflow.new(@checker, @generator)
  end

  def play
    puts "--- WELCOME TO MASTERMIND AI ---"
    puts "Think of a 4-digit code using numbers 1 through 6 (e.g., 1 4 3 6)."
    puts "Write it down on a piece of paper. Press ENTER when you are ready..."
    gets
    @game_flow.start_game
  end
end

n = Main.new
n.play