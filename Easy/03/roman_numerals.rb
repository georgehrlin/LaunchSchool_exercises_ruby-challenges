class RomanNumeral
  THOUSANDS = { 1 => 'M', 2 => 'MM', 3 => 'MMM' }
  HUNDREDS  = { 1 => 'C', 2 => 'CC', 3 => 'CCC', 4 => 'CD', 5 => 'D',
                6 => 'DC', 7 => 'DCC', 8 => 'DCCC', 9 => 'CM' }
  TENS      = { 1 => 'X', 2 => 'XX', 3 => 'XXX', 4 => 'XL', 5 => 'L',
                6 => 'LX', 7 => 'LXX', 8 => 'LXXX', 9 => 'XC' }
  ONES      = { 1 => 'I', 2 => 'II', 3 => 'III', 4 => 'IV', 5 => 'V',
                6 => 'VI', 7 => 'VII', 8 => 'VIII', 9 => 'IX' }
  DECIMALS = [ONES, TENS, HUNDREDS, THOUSANDS]

  def initialize(decimal_number)
    @decimal_number = decimal_number
  end

  def to_roman
    roman_number = ''
    @decimal_number.digits.each_with_index do |digit, index|
      next if digit.zero?
      roman_number.prepend(DECIMALS[index][digit])
    end
    roman_number
  end
end
