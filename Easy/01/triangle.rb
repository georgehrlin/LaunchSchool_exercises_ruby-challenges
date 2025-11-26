class Triangle
  def initialize(side1, side2, side3)
    raise ArgumentError unless valid_sides?(side1, side2, side3)
    @side1, @side2, @side3 = [side1, side2, side3]
  end

  def kind
    sides_tally = [@side1, @side2, @side3].tally

    case sides_tally.size
    when 1 then 'equilateral'
    when 2 then 'isosceles'
    when 3 then 'scalene'
    end
  end

  private

  def valid_sides?(side1, side2, side3)
    sorted_sides = [side1, side2, side3].sort

    sorted_sides[0] + sorted_sides[1] > sorted_sides[2] &&
    [side1, side2, side3].none? { |side| side <= 0 }
  end
end
