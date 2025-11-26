class Triangle
  def initialize(s1, s2, s3)
    @sides = [s1, s2, s3]

    if @sides.any? { |s| s <= 0 }
      raise ArgumentError, 'All sides must be greater than zero'
    end

    if @sides.sum <= @sides.max * 2
      raise ArgumentError, "Invalid side values"
    end
  end

  def kind()
    ['equilateral', 'isosceles', 'scalene'][@sides.uniq.size - 1]
  end
end
