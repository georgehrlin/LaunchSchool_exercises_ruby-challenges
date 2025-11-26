class DNA
  def initialize(sequence)
    @sequence = sequence
  end

  def hamming_distance(sequence_for_comparison)
    sequence1 = @sequence.chars
    sequence2 = sequence_for_comparison.chars

    result = 0
    [sequence1, sequence2].min_by(&:size).each_index do |index|
      result += 1 if sequence1[index] != sequence2[index]
    end

    result
  end
end
