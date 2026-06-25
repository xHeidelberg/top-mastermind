# :nodoc:
class Gameflow
  INITIAL_GUESS = [1, 1, 2, 2].freeze

  def initialize(checker, generator)
    @checker = checker
    @generator = generator
  end

  def start_game
    @computer_pool = @generator.generate_all_combination
    @current_guess = INITIAL_GUESS
    turn = 1

    loop do
      puts "\n--- Turn #{turn} ---"
      puts "My Guess is: #{@current_guess.inspect}"

      user_blacks = ask_for_pegs("Black (exact matches)")
      user_whites = ask_for_pegs("White (partial matches)")

      if invalid_peg_combination?(user_blacks, user_whites)
        puts "Wait a minute! It's mathematically impossible to have #{user_blacks} Blacks and #{user_whites} Whites. Let's try this turn again.".colorize(:red)
        next # Restarts the current turn loop without breaking the game
      end

      if user_blacks == 4
        puts "I solved your code in #{turn} turns! Game over.".colorize(:red)
        break
      end

      filter_pool!(user_blacks, user_whites)

      if @computer_pool.empty?
        puts "Error: The feedback you provided contradicts previous turns!".colorize(:red)
        puts "There are no remaining combinations that fit these rules. Please restart.".colorize(:green)
        break
      end

      @current_guess = @computer_pool.first
      turn += 1
    end
  end

  private

  def ask_for_pegs(peg_type)
    loop do
      print "Enter #{peg_type} pegs (0-4): "
      input = gets.chomp
      
      if input.match?(/\A[0-4]\z/)
        return input.to_i
      else
        puts "Invalid input. Please enter a number between 0 and 4."
      end
    end
  end

  def invalid_peg_combination?(blacks, whites)
    (blacks + whites > 4) || (blacks == 3 && whites == 1)
  end

  def filter_pool!(user_blacks, user_whites)
    @computer_pool.select! do |possible_code|
      simulated_black, simulated_white = @checker._checker(possible_code, @current_guess)
      simulated_black == user_blacks && simulated_white == user_whites
    end
  end
end