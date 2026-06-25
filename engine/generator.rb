# :nodocs
class Generator
  def generate_all_combination
    # range 1 to 5 to array
    (1..5).to_a.repeated_permutation(4).to_a
  end
end
