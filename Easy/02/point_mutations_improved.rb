class DNA
  def initialize(sequence)
    @sequence = sequence
  end

  def hamming_distance(comparison)
    differences = 0
    [@sequence, comparison].min_by(&:size).chars.each_index do |index|
      differences += 1 if @sequence[index] != comparison[index]
    end

    differences
  end
end
