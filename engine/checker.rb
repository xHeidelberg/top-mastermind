# class checker
class Checker
  def _checker(secret, guess)
    temp_secret = secret.dup
    temp_guess = guess.dup
    black_pegs = 0
    white_pegs = 0

    0.upto(3) do |i|
      if temp_guess[i] == temp_secret[i]
        black_pegs += 1
        temp_guess[i] = nil
        temp_secret[i] = nil
      end
    end

    0.upto(3) do |i|
      next if temp_guess[i].nil?

      match_index = temp_secret.index(temp_guess[i])

      if match_index != nil
        white_pegs += 1
        temp_secret[match_index] = nil
      end
    end
    [black_pegs, white_pegs]
  end
end