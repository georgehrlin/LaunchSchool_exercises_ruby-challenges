class Scrabble
  attr_reader :word

  LETTER_VALUES = {
    'a' => 1, 'b' => 3, 'c' => 3,  'd' => 2, 'e' => 1, 'f' => 4, 'g' => 2,
    'h' => 4, 'i' => 1, 'j' => 8,  'k' => 5, 'l' => 1, 'm' => 3, 'n' => 1,
    'o' => 1, 'p' => 3, 'q' => 10, 'r' => 1, 's' => 1, 't' => 1, 'u' => 1,
    'v' => 4, 'w' => 4,  'x' => 8, 'y' => 4, 'z' => 10
  }

  def initialize(word)
    @word = word.nil? ? '' : word.strip
  end

  def score
    word.downcase.chars.reduce(0) do |sum, letter|
      sum + convert_letter_to_score(letter)
    end
  end

  def self.score(word)
    Scrabble.new(word).score
  end

  private

  def convert_letter_to_score(letter)
    LETTER_VALUES.key?(letter) ? LETTER_VALUES[letter] : 0
  end
end
