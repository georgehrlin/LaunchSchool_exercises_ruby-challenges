class Anagram
  attr_reader :original_string

  def initialize(original_string)
    @original_string = original_string
  end

  def match(set_of_strings)
    processed_original = original_string.downcase.chars.sort
    set_of_strings.select do |string|
      string.downcase != original_string.downcase &&
        string.downcase.chars.sort == processed_original
    end
  end
end
