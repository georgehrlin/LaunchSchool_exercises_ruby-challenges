class Triangle
  attr_reader :sides

  def initialize(side1, side2, side3)
    @sides = [side1, side2, side3]
    raise ArgumentError, 'Sides entered are not valid!' unless valid?(@sides)
  end

  def kind
    sides_tally = @sides.tally

    case sides_tally.size
    when 1 then 'equilateral'
    when 2 then 'isosceles'
    else 'scalene'
    end
  end

  private

  def valid?(sides)
    sorted_sides = @sides.sort

    sorted_sides[0] + sorted_sides[1] > sorted_sides[2] &&
    @sides.none? { |side| side <= 0 }
  end
end
