class Anagram
  attr_reader :original_word

  def initialize(original_word)
    @original_word = original_word
  end

  def match(set_of_words)
    set_of_words.select do |word|
      different_words?(original_word, word) && anagrams?(original_word, word)
    end
  end

  private

  def different_words?(word1, word2)
    word1.downcase != word2.downcase
  end

  def anagrams?(word1, word2)
    word1.downcase.chars.sort == word2.downcase.chars.sort
  end
end
