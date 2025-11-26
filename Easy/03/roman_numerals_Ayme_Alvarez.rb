class RomanNumeral
  CONVERSION = {
    1 => %w[I X C M],
    2 => %w[II XX CC MM],
    3 => %w[III XXX CCC MMM],
    4 => %w[IV XL CD],
    5 => %w[V L D],
    6 => %w[VI LX DC],
    7 => %w[VII LXX DCC],
    8 => %w[VIII LXXX DCCC],
    9 => %w[IX XC CM],
    0 => ''
  }

  def initialize(decimal)
    @decimal = decimal
  end

  def to_roman
    digits = @decimal.digits

    roman_numerals_array = digits.map.with_index do |digit, idx|
      CONVERSION[digit][idx]
    end

    roman_numerals_array.reverse.join
  end
end
