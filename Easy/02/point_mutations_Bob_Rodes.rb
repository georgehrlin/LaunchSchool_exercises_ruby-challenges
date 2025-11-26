class DNA
  def initialize(sequence)
    @sequence = sequence
  end

  def hamming_distance(comparison)
    differences = 0
    @sequence.chars.each_index do |index|
      break if comparison[index].nil?
      differences += 1 if @sequence[index] != comparison[index]
    end

    differences
  end
end
